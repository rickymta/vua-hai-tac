package user.view.userInfoBox
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class VipPrivilegeItem extends Sprite
   {
      
      private const LINEMAX:int = 13;
      
      private const SPACE:int = 48;
      
      public function VipPrivilegeItem(param1:Array, param2:Boolean = false)
      {
         var _loc3_:String = null;
         var _loc6_:Label = null;
         var _loc7_:UISkin = null;
         var _loc8_:UISkin = null;
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < this.LINEMAX)
         {
            _loc3_ = param1[_loc5_];
            if(param2)
            {
               _loc7_ = UIManager.getUISkin(_loc3_);
               _loc8_ = UIManager.getUISkin("split_small_ver");
               _loc8_.y = 2;
               _loc8_.height = 300;
               if(_loc5_ == 0)
               {
                  _loc7_.y = 4;
                  _loc4_ = 40;
                  _loc7_.x = _loc4_;
                  _loc4_ = 145;
                  _loc8_.x = _loc4_;
               }
               else
               {
                  _loc7_.x = _loc4_ + 2 + (this.SPACE - _loc7_.width) / 2;
                  _loc7_.y = 8;
                  _loc4_ += this.SPACE;
                  _loc8_.x = _loc4_;
               }
               this.addChild(_loc7_);
               this.addChild(_loc8_);
            }
            else if(_loc3_ == "true")
            {
               _loc7_ = UIManager.getUISkin("vipYes");
               _loc7_.x = _loc4_ + 4;
               _loc4_ += this.SPACE;
               this.addChild(_loc7_);
            }
            else if(_loc3_ == "false")
            {
               _loc7_ = UIManager.getUISkin("vipNo");
               _loc7_.x = _loc4_ + 4;
               _loc4_ += this.SPACE;
               this.addChild(_loc7_);
            }
            else
            {
               _loc6_ = new Label(_loc3_,TextFormatLib.whiteLeading_12px,null,true);
               if(_loc5_ == 0)
               {
                  _loc6_.width = 145;
                  _loc6_.autoSize = TextFieldAutoSize.CENTER;
                  _loc4_ = 145;
               }
               else
               {
                  _loc6_.width = this.SPACE;
                  _loc6_.x = _loc4_ + (this.SPACE - _loc6_.width) / 2;
                  _loc4_ += this.SPACE;
               }
               _loc6_.htmlText = _loc3_;
               this.addChild(_loc6_);
            }
            _loc5_++;
         }
      }
   }
}

