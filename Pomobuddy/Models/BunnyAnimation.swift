import SpriteKit

class BunnyAnimation: SKScene {
    override func didMove(to view: SKView) {
        backgroundColor = .white
        
        // loop through 4 images for animation frames
        var walkFrames: [SKTexture] = []
        for i in 1...4 {
            let texture = SKTexture(imageNamed: "bunny_walk_\(i)")
            texture.filteringMode = .nearest
            walkFrames.append(texture)
        }

        // create and position sprite
        let character = SKSpriteNode(texture: walkFrames.first)
        character.position = CGPoint(x: size.width / 2, y: size.height / 2)
        addChild(character)

        // create and run animation, loop forever
        let walkAnimation = SKAction.repeatForever(
            SKAction.animate(with: walkFrames, timePerFrame: 0.3)
        )
        character.run(walkAnimation)
    }
}
