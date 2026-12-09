package game.modules.guide.view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import mmo.ui.control.UISprite;
   
   public class GuideArrow extends UISprite
   {
      
      public static const LEFT:int = 0;
      
      public static const RIGHT:int = 1;
      
      public static const UP:int = 2;
      
      public static const DOWN:int = 3;
      
      public var leftArrow:MovieClip;
      
      public var rightArrow:MovieClip;
      
      public var upArrow:MovieClip;
      
      public var downArrow:MovieClip;
      
      private var _direction:int;
      
      public function GuideArrow()
      {
         this.mouseEnabled = false;
         this.mouseChildren = false;
         super();
         this.leftArrow = AssetManager.getMc("guideleft");
         this.leftArrow.stop();
         this.leftArrow.visible = false;
         this.leftArrow.mouseChildren = false;
         this.leftArrow.mouseEnabled = false;
         this.addChild(this.leftArrow);
         this.rightArrow = AssetManager.getMc("guideright");
         this.rightArrow.visible = false;
         this.rightArrow.stop();
         this.rightArrow.mouseChildren = false;
         this.rightArrow.mouseEnabled = false;
         this.addChild(this.rightArrow);
         this.upArrow = AssetManager.getMc("guideup");
         this.upArrow.visible = false;
         this.upArrow.stop();
         this.upArrow.mouseChildren = false;
         this.upArrow.mouseEnabled = false;
         this.addChild(this.upArrow);
         this.downArrow = AssetManager.getMc("guidedown");
         this.downArrow.visible = false;
         this.downArrow.stop();
         this.downArrow.mouseChildren = false;
         this.downArrow.mouseEnabled = false;
         this.addChild(this.downArrow);
      }
      
      public function showArrow(param1:int, param2:String, param3:int, param4:int) : void
      {
         this._direction = param1;
         switch(param1)
         {
            case LEFT:
               this.leftArrow.visible = true;
               this.leftArrow.play();
               this.leftArrow.x = param3 + 88;
               this.leftArrow.y = param4;
               this.leftArrow.mc.mc.text.text = param2;
               break;
            case RIGHT:
               this.rightArrow.visible = true;
               this.rightArrow.play();
               this.rightArrow.x = param3 - 88;
               this.rightArrow.y = param4;
               this.rightArrow.mc.mc.text.text = param2;
               break;
            case UP:
               this.upArrow.visible = true;
               this.upArrow.play();
               this.upArrow.x = param3;
               this.upArrow.y = param4 + 42;
               this.upArrow.mc.mc.text.text = param2;
               break;
            case DOWN:
               this.downArrow.visible = true;
               this.downArrow.play();
               this.downArrow.x = param3;
               this.downArrow.y = param4 - 42;
               this.downArrow.mc.mc.text.text = param2;
         }
      }
      
      override public function dispose() : void
      {
         this.leftArrow.stop();
         this.rightArrow.stop();
         this.upArrow.stop();
         this.downArrow.stop();
         super.dispose();
      }
   }
}

