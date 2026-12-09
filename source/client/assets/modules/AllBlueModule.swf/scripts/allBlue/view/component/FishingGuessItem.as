package allBlue.view.component
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class FishingGuessItem extends Sprite
   {
      
      private var _id:int;
      
      public function FishingGuessItem(param1:int, param2:String)
      {
         super();
         this._id = param1;
         var _loc3_:ImgButton = new ImgButton(UIManager.getMultiUISkin("allblueFingerGameBtn" + param1));
         this.addChild(_loc3_);
         _loc3_.setToolTip(param2,UISprite.RIGHT_BOTTOM);
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

