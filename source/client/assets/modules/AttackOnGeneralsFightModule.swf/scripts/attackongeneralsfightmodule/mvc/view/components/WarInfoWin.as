package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.model.vo.MemberVO;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class WarInfoWin extends UISprite
   {
      
      public var sp:UISprite;
      
      public var personArr:Array = [];
      
      public function WarInfoWin()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bg_v5");
         _loc1_.setSize(273,143);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.48"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 147;
         _loc2_.y = 4;
         this.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.49"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 220;
         _loc3_.y = 4;
         this.addChild(_loc3_);
         this.sp = new UISprite();
         this.addChild(this.sp);
      }
      
      public function setInfo(param1:Vector.<MemberVO>, param2:int = 0) : void
      {
         var _loc4_:WarItemInfo = null;
         if(param2 != 0)
         {
            this.personArr.push(param2);
         }
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_])
            {
               _loc4_ = new WarItemInfo(String(_loc3_));
               _loc4_.x = 10;
               _loc4_.y = 32 + _loc4_.height * _loc3_;
               _loc4_.setItem(param1[_loc3_],this.personArr);
               this.sp.addChild(_loc4_);
            }
            _loc3_++;
         }
      }
   }
}

