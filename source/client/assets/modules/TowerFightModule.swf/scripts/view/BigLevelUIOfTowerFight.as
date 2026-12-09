package view
{
   import game.data.MainData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BigLevelUIOfTowerFight extends UISprite
   {
      
      public var hideBtn:Button;
      
      public var openLevel:Label;
      
      public var data:int;
      
      public function BigLevelUIOfTowerFight()
      {
         super();
         this.openLevel = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.openLevel.y = 8;
         this.openLevel.visible = false;
         addChild(this.openLevel);
      }
      
      public function setInfo(param1:Object) : void
      {
         if(MainData.getInstance().groupData.roleModle.level < param1.needLevel)
         {
            this.openLevel.visible = true;
            this.openLevel.text = StringUtil.substitute(Globalization.getString("towerfight.26"),param1.needLevel);
         }
         else
         {
            this.openLevel.visible = false;
         }
      }
   }
}

