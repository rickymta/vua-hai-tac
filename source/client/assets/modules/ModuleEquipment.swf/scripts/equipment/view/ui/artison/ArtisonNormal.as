package equipment.view.ui.artison
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ArtisonNormal extends UISprite
   {
      
      public var artisonTypeLv:Label;
      
      public var artisonTypeName:Label;
      
      public var artisonIconBg:UISkin;
      
      public var artisonTypeIcon:Icon;
      
      public var artisonDesc:Label;
      
      public var type:int;
      
      public function ArtisonNormal()
      {
         super();
         this.artisonTypeLv = new Label("",TextFormatLib.format_verdana_0xffc932_11px);
         this.artisonTypeLv.x = 10;
         this.artisonTypeLv.y = 0;
         this.addChild(this.artisonTypeLv);
         this.artisonTypeName = new Label("",TextFormatLib.format_0xfff5ce_12px);
         this.artisonTypeName.x = 37;
         this.artisonTypeName.y = 0;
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

