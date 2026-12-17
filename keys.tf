resource "aws_key_pair" "mykeys" {
   key_name = "terra-keys" 
   public_key = file("C:/Users/Lavatech/.ssh/id_ed25519.pub") 
}
