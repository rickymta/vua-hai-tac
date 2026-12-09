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
   
   public class WarItemInfo extends UISprite
   {
      
      public var icon:UISkin;
      
      public var personName:Label;
      
      public var killGrade:Label;
      
      public var integral:Label;
      
      public function WarItemInfo(param1:String)
      {
         super();
         this.icon = UIManager.getUISkin("AttackOnGeneralsFightUserLogo" + param1);
         this.icon.y = -5;
         this.addChild(this.icon);
         this.personName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.personName.x = 30;
         this.addChild(this.personName);
         this.killGrade = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killGrade.x = 150;
         this.addChild(this.killGrade);
         this.integral = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.integral.x = 210;
         this.addChild(this.integral);
      }
      
      public function setItem(param1:MemberVO, param2:Array) : void
      {
         if(param2.indexOf(param1.id) != -1)
         {
            this.personName.htmlText = param1.name + Globalization.getString("AttackTeamGroupUpMoudle.50");
         }
         else
         {
            this.personName.text = param1.name;
         }
         this.killGrade.text = String(param1.killNum);
         this.integral.text = String(param1.score);
      }
   }
}

