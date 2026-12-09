package manlymodule.mvc.view.components
{
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import util.VectorUtilities;
   
   public class SceneBTNComp extends UISprite
   {
      
      public static const BTN_QIANGHUA:String = "ManlyModuleBTNQianghua";
      
      public static const BTN_HELP:String = "ManlyModuleBTNHelp";
      
      public static const BTN_EXIT:String = "ManlyModuleBTNExit";
      
      public static const BTN_JINJIE:String = "ManlyModuleBTNJinjie";
      
      public static const BTN_SHILIAN:String = "ManlyModuleBTNShilian";
      
      private var _imgBTN:Vector.<ImgButton>;
      
      private var curSkinName:String;
      
      public function SceneBTNComp(param1:Number = 0, param2:int = 1, param3:String = "")
      {
         var _loc7_:Number = NaN;
         super();
         this.curSkinName = param3;
         if(this.curSkinName == "")
         {
            this.curSkinName = "soul_Help_button";
         }
         var _loc4_:Vector.<String> = VectorUtilities.getFixedString(["ManlyModuleBTNQianghua","ManlyModuleBTNJinjie",this.curSkinName,"btn_back"]);
         var _loc5_:Vector.<String> = VectorUtilities.getFixedString([BTN_QIANGHUA,BTN_JINJIE,BTN_HELP,BTN_EXIT]);
         this._imgBTN = new Vector.<ImgButton>(_loc4_.length,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_.length)
         {
            this._imgBTN[_loc6_] = addChild(new ImgButton(UIManager.getMultiUISkin(_loc4_[_loc6_]))) as ImgButton;
            if(_loc6_)
            {
               if(param2)
               {
                  _loc7_ = Number(this._imgBTN[_loc6_ - 1].width);
                  if(_loc6_ == 1)
                  {
                     _loc7_ = 60;
                  }
                  this._imgBTN[_loc6_].x = this._imgBTN[_loc6_ - 1].x + _loc7_ + param1;
                  switch(_loc5_[_loc6_])
                  {
                     case BTN_HELP:
                        if(param3 == "")
                        {
                           this._imgBTN[_loc6_].x -= 4;
                           this._imgBTN[_loc6_].y = 1;
                        }
                        else
                        {
                           this._imgBTN[_loc6_].x -= 4;
                           this._imgBTN[_loc6_].y = -10;
                        }
                        break;
                     case BTN_EXIT:
                        this._imgBTN[_loc6_].x += 2;
                  }
               }
               else
               {
                  this._imgBTN[_loc6_].y = this._imgBTN[_loc6_ - 1].y + this._imgBTN[_loc6_ - 1].height + param1;
               }
            }
            this._imgBTN[_loc6_].name = _loc5_[_loc6_];
            _loc6_++;
         }
      }
      
      public function btnEnabled(param1:Boolean, param2:int) : void
      {
         this._imgBTN[param2].enabled = param1;
      }
   }
}

