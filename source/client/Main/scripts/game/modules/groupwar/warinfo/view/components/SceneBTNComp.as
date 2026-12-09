package game.modules.groupwar.warinfo.view.components
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.groupwar.utils.TextureName;
   import mmo.ui.control.button.ImgButton;
   import util.VectorUtilities;
   
   public class SceneBTNComp extends Sprite
   {
      
      private var _imgBTN:Vector.<ImgButton>;
      
      public function SceneBTNComp(param1:Number = 18, param2:int = 1)
      {
         super();
         this._imgBTN = new Vector.<ImgButton>(3,true);
         var _loc3_:Vector.<String> = VectorUtilities.getFixedString([TextureName.BTN_FORMATION,TextureName.BTN_PARTNER,TextureName.BTN_BACK]);
         var _loc4_:int = 0;
         while(_loc4_ < 3)
         {
            this._imgBTN[_loc4_] = addChild(new ImgButton(UIManager.getMultiUISkin(_loc3_[_loc4_]))) as ImgButton;
            if(_loc4_)
            {
               if(param2)
               {
                  this._imgBTN[_loc4_].x = this._imgBTN[_loc4_ - 1].x + this._imgBTN[_loc4_ - 1].width + param1;
               }
               else
               {
                  this._imgBTN[_loc4_].y = this._imgBTN[_loc4_ - 1].y + this._imgBTN[_loc4_ - 1].height + param1;
               }
            }
            this._imgBTN[_loc4_].name = _loc3_[_loc4_];
            _loc4_++;
         }
      }
      
      public function btnEnabled(param1:Boolean, param2:int) : void
      {
         this._imgBTN[param2].enabled = param1;
      }
   }
}

