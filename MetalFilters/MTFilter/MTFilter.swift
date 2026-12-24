//
//  MTFilter.swift
//  MetalFilters
//
//  Created by xu.shuifeng on 2018/6/7.
//  Copyright © 2018 shuifeng.me. All rights reserved.
//

import Foundation
import MetalPetal

class MTFilter: NSObject, MTIUnaryFilter {
    
    required override init() { }
    
    // MARK: - Should overrided by subclasses
    class var name: String { return "" }
    
    /// border image Name
    var borderName: String { return "" }

    /// fragment shader name in Metal
    var fragmentName: String { return "" }

    /// Textures, key should match parameter name
    var samplers: [String: String] { return [:] }
    
    var parameters: [String: Any] { return [:] }
    
    /// Strength to adjust filter, ranges in [0.0, 1.0]
    /// if value is 0.0, means no filter effect
    /// if values is 1.0, means full filter effect
    var strength: Float = 1.0
    
    /// override this function to modifiy samplers if needed
    ///
    /// - Returns: final samplers passes into Metal
    func modifySamplersIfNeeded(_ samplers: [MTIImage]) -> [MTIImage] {
        return samplers
    }

    // MARK: - MTIUnaryFilter
    
    var inputImage: MTIImage?
    
    var outputPixelFormat: MTLPixelFormat = .invalid
    
    var outputImage: MTIImage? {
        guard let input = inputImage else {
            return inputImage
        }
        
        var images: [MTIImage] = []
        for key in samplers.keys.sorted() {
            guard let imageName = samplers[key], !imageName.isEmpty else {
                continue
            }
            guard let image = samplerImage(named: imageName) else {
                // A missing sampler asset would shift shader texture
                // indices; degrade to the unfiltered input instead of
                // crashing or rendering with the wrong textures.
                return input
            }
            images.append(image)
        }
        images = modifySamplersIfNeeded(images)
        images.insert(input, at: 0)
        
        let outputDescriptors = [
            MTIRenderPassOutputDescriptor(dimensions: MTITextureDimensions(cgSize: input.size), pixelFormat: outputPixelFormat)
        ]
        
        var params = parameters
        if params["strength"] == nil {
            params["strength"] = strength
        }
        return kernel.apply(toInputImages: images, parameters: params, outputDescriptors: outputDescriptors).first
    }
    
    var kernel: MTIRenderPipelineKernel {
        let vertexDescriptor = MTIFunctionDescriptor(name: MTIFilterPassthroughVertexFunctionName)
        let fragmentDescriptor = MTIFunctionDescriptor(name: fragmentName, libraryURL: MTIDefaultLibraryURLForBundle(Bundle.main))
        let kernel = MTIRenderPipelineKernel(vertexFunctionDescriptor: vertexDescriptor, fragmentFunctionDescriptor: fragmentDescriptor)
        return kernel
    }
    
    func samplerImage(named name: String) -> MTIImage? {
        if let imageUrl = MTFilterManager.shared.url(forResource: name) {
            if name.hasSuffix(".pvr") {
                guard let device = MTFilterManager.shared.device else {
                    return nil
                }
                let loader = MTKTextureLoader(device: device)
                do {
                    let texture = try loader.newTexture(URL: imageUrl, options: [
                        MTKTextureLoader.Option.SRGB: false
                    ])
                    return MTIImage(texture: texture, alphaType: .alphaIsOne)
                } catch {
                    print(error)
                }
            } else if let ciImage = CIImage(contentsOf: imageUrl) {
                return MTIImage(ciImage: ciImage, isOpaque: true)
            }
        }
        return nil
    }
    
    var borderImage: MTIImage? {
        return samplerImage(named: borderName)
    }
}
