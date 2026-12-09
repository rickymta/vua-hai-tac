package equipment.view.ui.artison
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ArtisonHigh extends UISprite
   {
      
      public var artisonTypeName:Label;
      
      public var artisonIconBg:UISkin;
      
      public var artisonTypeIcon:Icon;
      
      public var artisanLevelInfo:Label;
      
      public var artisonDesc:Label;
      
      public var type:int;
      
      public function ArtisonHigh()
      {
         super();
         this.artisonTypeName = new Label("",TextFormatLib.format_0xfff5ce_12px);
         this.artisonTypeName.x = 24;
         this.artisonTypeName.y = 0;
         this.artisonTypeName.width = 48;
         this.artisonTypeName.autoSize = "center";
         this.addChild(this.artisonTypeName);
         this.artisonIconBg = UIManager.getUISkin("headSlot");
         this.artisonIconBg.x = 14;
         this.artisonIconBg.y = 18;
         this.artisonIconBg.width = 70;
         this.artisonIconBg.height = 70;
         this.addChild(this.artisonIconBg);
         this.artisonTypeIcon = new Icon();
         this.artisonTypeIcon.x = 14;
         this.artisonTypeIcon.y = 18;
         this.addChild(this.artisonTypeIcon);
         this.artisanLevelInfo = new Label("",TextFormatLib.format_verdana_0xff0000_12px,null,true);
         this.artisanLevelInfo.y = 66;
         this.artisanLevelInfo.autoSize = "center";
         this.artisanLevelInfo.width = 98;
         this.addChild(this.artisanLevelInfo);
         this.artisonDesc = new Label("",TextFormatLib.format_0xffed89_12px);
         this.artisonDesc.x = 18;
         this.artisonDesc.y = 88;
         this.artisonDesc.width = 66;
         this.artisonDesc.autoSize = "center";
         this.artisonDesc.wordWrap = true;
         this.addChild(this.artisonDesc);
      }
   }
}

