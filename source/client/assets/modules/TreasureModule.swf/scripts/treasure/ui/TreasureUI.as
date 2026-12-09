package treasure.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TreasureUI extends Sprite
   {
      
      public var wildMaps:MapsUI;
      
      public var oceanMaps:MapsUI;
      
      public var btnRefreshWild:Button;
      
      public var btnRefreshOcean:Button;
      
      public var btnStratSearch:Button;
      
      public var btnClose:Button;
      
      public var lblRefreshSpendDes:Label;
      
      public var lblRefreshTimesDes:Label;
      
      public var lblSearchTimesDes:Label;
      
      public var treasureMapDetailUI:TreasureMapDetailUI;
      
      public function TreasureUI()
      {
         super();
         this.wildMaps = new MapsUI();
         this.wildMaps.y = 30;
         this.wildMaps.x = 1;
         this.wildMaps.lblTitle.text = Globalization.yewaicangbaotu;
         addChild(this.wildMaps);
         this.oceanMaps = new MapsUI();
         this.oceanMaps.y = 170;
         this.oceanMaps.x = 1;
         this.oceanMaps.lblTitle.text = Globalization.haiyucangbaotu;
         addChild(this.oceanMaps);
         this.treasureMapDetailUI = new TreasureMapDetailUI();
         this.treasureMapDetailUI.y = 315;
         this.treasureMapDetailUI.x = 1;
         addChild(this.treasureMapDetailUI);
         var _loc1_:Label = new Label();
         _loc1_.htmlText = Globalization.fanhangshijian20fenzhong;
         _loc1_.x = 135;
         _loc1_.y = 95;
         this.treasureMapDetailUI.addChild(_loc1_);
         this.lblRefreshSpendDes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblRefreshSpendDes.x = 575;
         this.lblRefreshSpendDes.y = 105;
         addChild(this.lblRefreshSpendDes);
         this.lblRefreshTimesDes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblRefreshTimesDes.x = 575;
         this.lblRefreshTimesDes.y = 125;
         addChild(this.lblRefreshTimesDes);
         this.lblSearchTimesDes = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.lblSearchTimesDes.x = 575;
         this.lblSearchTimesDes.y = 265;
         addChild(this.lblSearchTimesDes);
         this.btnRefreshWild = new Button(Globalization.getString("treasure.1"),null,90);
         this.btnRefreshWild.x = 582;
         this.btnRefreshWild.y = 65;
         addChild(this.btnRefreshWild);
         this.btnRefreshOcean = new Button(Globalization.getString("treasure.2"),null,90);
         this.btnRefreshOcean.x = 582;
         this.btnRefreshOcean.y = 210;
         addChild(this.btnRefreshOcean);
         this.btnStratSearch = new Button(Globalization.kaishixunbao,null,75);
         this.btnStratSearch.x = 235;
         this.btnStratSearch.y = 460;
         addChild(this.btnStratSearch);
         this.btnClose = new Button(Globalization.guanbi,null,75);
         this.btnClose.x = 370;
         this.btnClose.y = 460;
         addChild(this.btnClose);
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg");
         _loc2_.width = 160;
         _loc2_.height = 135;
         _loc2_.x = 530;
         _loc2_.y = 310;
         this.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.xunbaoshuoming,TextFormatLib.format_0xebce82_12px);
         _loc3_.x = 583;
         _loc3_.y = 314;
         addChild(_loc3_);
         var _loc4_:Label = new Label("",TextFormatLib.format_0xfff5ce_12px);
         _loc4_.text = Globalization.meicishuaxindoukeneng;
         _loc4_.x = 545;
         _loc4_.y = 345;
         addChild(_loc4_);
      }
   }
}

