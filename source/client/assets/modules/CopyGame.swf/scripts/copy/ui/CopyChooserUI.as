package copy.ui
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class CopyChooserUI extends UISprite
   {
      
      private var uiManager:UIManager;
      
      public var skin_2:UISkin;
      
      public var skin_5:UISkin;
      
      public var skin_4:UISkin;
      
      public var skin_1:UISkin;
      
      public var skin_3:UISkin;
      
      public var skin_6:UISkin;
      
      public var skin_7:UISkin;
      
      public var label_1:Label;
      
      public var label_2:Label;
      
      public var enterCopy_btn:Button;
      
      public var continue_att_btn:Button;
      
      public var label_3:Label;
      
      public var label_5:Label;
      
      public var skin_8:UISkin;
      
      public var skin_9:UISkin;
      
      public var label_6:Label;
      
      public var label_7:Label;
      
      public var skin_10:UISkin;
      
      public var awardItemSlot:Slot;
      
      public var label_4:Label;
      
      public var label_8:Label;
      
      public var label_9:Label;
      
      public var btn_right:Button;
      
      public var btn_left:Button;
      
      public var label_11:Label;
      
      public var label_12:Label;
      
      private var _mapContainer:Sprite;
      
      private var _bossIcon:Icon;
      
      private var _copyThum:Icon;
      
      public function CopyChooserUI()
      {
         super();
         this.skin_2 = UIManager.getUISkin("group_bg");
         this.skin_2.x = 10;
         this.skin_2.y = 37;
         this.skin_2.width = 661;
         this.skin_2.height = 486;
         this.addChild(this.skin_2);
         this.skin_5 = UIManager.getUISkin("areaBack");
         this.skin_5.x = 680;
         this.skin_5.y = 341;
         this.skin_5.width = 210;
         this.skin_5.height = 66;
         this.addChild(this.skin_5);
         this.skin_4 = UIManager.getUISkin("areaBack");
         this.skin_4.x = 680;
         this.skin_4.y = 221;
         this.skin_4.width = 210;
         this.skin_4.height = 90;
         this.addChild(this.skin_4);
         this.skin_1 = UIManager.getUISkin("title_bg");
         this.skin_1.x = 671;
         this.skin_1.y = 209;
         this.skin_1.width = 77;
         this.skin_1.height = 26;
         this.addChild(this.skin_1);
         this.skin_3 = UIManager.getUISkin("copy_boss_bg");
         this.skin_3.x = 680;
         this.skin_3.y = 37;
         this.skin_3.width = 210;
         this.skin_3.height = 160;
         this.addChild(this.skin_3);
         this.skin_6 = UIManager.getUISkin("title_bg");
         this.skin_6.x = 671;
         this.skin_6.y = 329;
         this.skin_6.width = 77;
         this.skin_6.height = 26;
         this.addChild(this.skin_6);
         this._copyThum = new Icon();
         this._copyThum.x = 686;
         this._copyThum.y = 43;
         addChild(this._copyThum);
         this.skin_7 = UIManager.getUISkin("copy_info");
         this.skin_7.x = 680;
         this.skin_7.y = 160;
         this.skin_7.width = 167;
         this.skin_7.height = 36;
         this.addChild(this.skin_7);
         this.label_1 = new Label("",TextFormatLib.format_0xfff5ce_12px,null,true,false);
         this.label_1.filters = [FilterLib.glow_0x272727];
         this.label_1.x = 680;
         this.label_1.y = 160;
         this.label_1.width = 34;
         this.label_1.height = 20;
         this.addChild(this.label_1);
         this.label_2 = new Label("",TextFormatLib.format_0xFFB932_12px,null,true,false);
         this.label_2.filters = [FilterLib.glow_0x272727];
         this.label_2.x = 680;
         this.label_2.y = 178;
         this.label_2.width = 34;
         this.label_2.height = 20;
         this.addChild(this.label_2);
         this.enterCopy_btn = new Button("",null,170,UIManager.getMultiUISkin("enter_copy"));
         this.enterCopy_btn.x = 701;
         this.enterCopy_btn.y = 426;
         this.enterCopy_btn.width = 170;
         this.enterCopy_btn.height = 63;
         this.addChild(this.enterCopy_btn);
         this.continue_att_btn = new Button(Globalization.getString("copy.19"),TextFormatLib.format_0xFFB932_12px,84,UIManager.getMultiUISkin("btn_normal"));
         this.continue_att_btn.textLabel.filters = [FilterLib.glow_0x272727];
         this.continue_att_btn.x = 795;
         this.continue_att_btn.y = 494;
         this.continue_att_btn.width = 84;
         this.continue_att_btn.height = 31;
         this.addChild(this.continue_att_btn);
         this.label_3 = new Label(Globalization.getString("copy.20"),TextFormatLib.format_0xebce82_12px,null,true,false);
         this.label_3.filters = [FilterLib.glow_0x272727];
         this.label_3.x = 683;
         this.label_3.y = 211;
         this.label_3.width = 34;
         this.label_3.height = 20;
         this.addChild(this.label_3);
         this.label_5 = new Label(Globalization.getString("copy.21"),TextFormatLib.format_0xebce82_12px,null,true,false);
         this.label_5.filters = [FilterLib.glow_0x272727];
         this.label_5.x = 683;
         this.label_5.y = 331;
         this.label_5.width = 34;
         this.label_5.height = 20;
         this.addChild(this.label_5);
         this.skin_8 = UIManager.getUISkin("label_money");
         this.skin_8.x = 680;
         this.skin_8.y = 358;
         this.skin_8.width = 145;
         this.skin_8.height = 21;
         this.addChild(this.skin_8);
         this.skin_9 = UIManager.getUISkin("label_money");
         this.skin_9.x = 680;
         this.skin_9.y = 382;
         this.skin_9.width = 145;
         this.skin_9.height = 21;
         this.addChild(this.skin_9);
         this.label_6 = new Label("",TextFormatLib.format_0xfff5ce_12px,null,true,false);
         this.label_6.x = 720;
         this.label_6.y = 358;
         this.label_6.width = 34;
         this.label_6.height = 20;
         this.addChild(this.label_6);
         this.label_7 = new Label("",TextFormatLib.format_0xfff5ce_12px,null,true,false);
         this.label_7.x = 720;
         this.label_7.y = 382;
         this.label_7.width = 34;
         this.label_7.height = 20;
         this.addChild(this.label_7);
         this.skin_10 = UIManager.getUISkin("header");
         this.skin_10.x = 680;
         this.skin_10.y = 233;
         this.skin_10.width = 70;
         this.skin_10.height = 70;
         this.addChild(this.skin_10);
         this._bossIcon = new Icon();
         this._bossIcon.x = 680;
         this._bossIcon.y = 233;
         addChild(this._bossIcon);
         this.awardItemSlot = new Slot();
         this.awardItemSlot.x = 837;
         this.awardItemSlot.y = 354;
         this.awardItemSlot.width = 48;
         this.awardItemSlot.height = 48;
         this.addChild(this.awardItemSlot);
         this.label_4 = new Label("",TextFormatLib.format_0xFFB932_12px,null,true,false);
         this.label_4.filters = [FilterLib.glow_0x272727];
         this.label_4.x = 759.5;
         this.label_4.y = 231.5;
         this.label_4.width = 34;
         this.label_4.height = 20;
         this.addChild(this.label_4);
         this.label_8 = new Label(Globalization.beili,TextFormatLib.format_0xFFB932_12px,null,true,false);
         this.label_8.filters = [FilterLib.glow_0x272727];
         this.label_8.x = 682;
         this.label_8.y = 358;
         this.label_8.width = 34;
         this.label_8.height = 20;
         this.addChild(this.label_8);
         this.label_9 = new Label(Globalization.yueli,TextFormatLib.format_0xFFB932_12px,null,true,false);
         this.label_9.filters = [FilterLib.glow_0x272727];
         this.label_9.x = 683;
         this.label_9.y = 382;
         this.label_9.width = 34;
         this.label_9.height = 20;
         this.addChild(this.label_9);
         this.label_11 = new Label("",TextFormatLib.format_0xFFB932_12px,null,true,false);
         this.label_11.filters = [FilterLib.glow_0x272727];
         this.label_11.x = 806;
         this.label_11.y = 231;
         this.label_11.width = 34;
         this.label_11.height = 20;
         this.addChild(this.label_11);
         this.label_12 = new Label("",TextFormatLib.format_0xfff5ce_12px,null,true,false);
         this.label_12.x = 759;
         this.label_12.y = 255;
         this.label_12.wordWrap = true;
         this.label_12.multiline = true;
         this.label_12.width = 130;
         this.label_12.height = 60;
         this.addChild(this.label_12);
         this._mapContainer = new Sprite();
         this._mapContainer.x = 21;
         this._mapContainer.y = 47;
         addChild(this._mapContainer);
         this.btn_right = new Button("",null,16,UIManager.getMultiUISkin("copy_choooser_right"));
         this.btn_right.x = 640;
         this.btn_right.y = 236;
         this.btn_right.width = 16;
         this.btn_right.height = 62;
         this.addChild(this.btn_right);
         this.btn_left = new Button("",null,16,UIManager.getMultiUISkin("copy_choooser_left"));
         this.btn_left.x = 26;
         this.btn_left.y = 235;
         this.btn_left.width = 16;
         this.btn_left.height = 62;
         this.addChild(this.btn_left);
      }
      
      public function addMap(param1:DisplayObject) : void
      {
         this._mapContainer.addChild(param1);
      }
      
      public function addBossIcon(param1:String) : void
      {
         this._bossIcon.setData(param1);
      }
      
      public function addCopyThum(param1:String) : void
      {
         this._copyThum.setData(param1);
      }
   }
}

