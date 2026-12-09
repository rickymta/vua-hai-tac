package crossservershipfightmodule.mvc.view.components
{
   import crossservershipfightmodule.mvc.view.utils.Texture;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.button.ImgButton;
   import util.VectorUtilities;
   
   public class SceneBTNComp extends Sprite
   {
      
      public static const BTN_TRANSFER:String = "BTNTRANSFERSceneBTNComp";
      
      public static const BTN_SAY:String = "BTNSAYSceneBTNComp";
      
      public static const BTN_SHIP:String = "BTNSHIPSceneBTNComp";
      
      public static const BTN_HELP:String = "BTNHELPSceneBTNComp";
      
      public static const BTN_QUIT:String = "BTNQUITSceneBTNComp";
      
      private var _imgBTN:Vector.<ImgButton>;
      
      private var _sayGlow:MovieClip;
      
      public function SceneBTNComp(param1:Number = 10, param2:int = 1)
      {
         super();
         var _loc3_:Vector.<String> = VectorUtilities.getFixedString([Texture.BTN_TRANSFER,Texture.BTN_SAY,Texture.BTN_SHIP,Texture.BTN_HELP,Texture.BTN_QUIT]);
         var _loc4_:Vector.<String> = VectorUtilities.getFixedString([BTN_TRANSFER,BTN_SAY,BTN_SHIP,BTN_HELP,BTN_QUIT]);
         var _loc5_:int = int(_loc3_.length);
         this._imgBTN = new Vector.<ImgButton>(_loc5_,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            this._imgBTN[_loc6_] = addChild(new ImgButton(UIManager.getMultiUISkin(_loc3_[_loc6_]))) as ImgButton;
            if(_loc6_)
            {
               if(param2)
               {
                  this._imgBTN[_loc6_].x = this._imgBTN[_loc6_ - 1].x + this._imgBTN[_loc6_ - 1].width + param1;
               }
               else
               {
                  this._imgBTN[_loc6_].y = this._imgBTN[_loc6_ - 1].y + this._imgBTN[_loc6_ - 1].height + param1;
               }
            }
            this._imgBTN[_loc6_].name = _loc4_[_loc6_];
            if(_loc6_ != 3)
            {
               this._imgBTN[_loc6_].y -= 2;
            }
            else
            {
               this._imgBTN[_loc6_].y += 1;
            }
            if(_loc6_ == 4)
            {
               this._imgBTN[_loc6_].y -= 7;
            }
            _loc6_++;
         }
      }
      
      public function sayGlow(param1:Boolean) : void
      {
         if(param1 && this._sayGlow == null)
         {
            this._sayGlow = addChildAt(AssetManager.getMc(Texture.SAY_GLOW),0) as MovieClip;
            this._sayGlow.x = this._imgBTN[1].x + 40;
            this._sayGlow.y = this._imgBTN[1].y + 35;
         }
         else if(!param1 && Boolean(this._sayGlow))
         {
            if(this._sayGlow.parent)
            {
               this._sayGlow.parent.removeChild(this._sayGlow);
            }
            this._sayGlow.stop();
            this._sayGlow = null;
         }
      }
   }
}

