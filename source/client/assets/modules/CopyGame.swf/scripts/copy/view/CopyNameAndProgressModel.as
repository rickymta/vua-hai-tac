package copy.view
{
   import copy.ui.CopyNameAndProgressUI;
   import flash.display.Sprite;
   import flash.text.TextField;
   import mmo.ui.control.UISkin;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CopyNameAndProgressModel extends Sprite
   {
      
      private var _ui:CopyNameAndProgressUI;
      
      public function CopyNameAndProgressModel()
      {
         super();
         this._ui = new CopyNameAndProgressUI();
         addChild(this._ui);
      }
      
      public function setNameAndProgress(param1:String, param2:Number) : void
      {
         var _loc3_:TextField = this._ui.tf;
         var _loc4_:UISkin = this._ui.bg;
         _loc3_.text = StringUtil.substitute(Globalization.getString("copy.76"),param1,param2);
         var _loc5_:Number = _loc3_.width;
         var _loc6_:Number = _loc3_.height;
         _loc4_.width = _loc5_ + 60;
         _loc4_.height = _loc6_ + 20;
         _loc3_.x = _loc4_.width - _loc5_ >> 1;
         _loc3_.y = _loc4_.height - _loc6_ >> 1;
      }
   }
}

