package cmodule.encrypt
{
   import flash.display.Sprite;
   
   public class ConSprite extends Sprite
   {
      
      private var runner:CRunner = new CRunner();
      
      public function ConSprite()
      {
         super();
         if(cmodule.encrypt.gsprite)
         {
            cmodule.encrypt.log(1,"More than one sprite!");
         }
         cmodule.encrypt.gsprite = this;
         this.runner.startSystem();
      }
   }
}

