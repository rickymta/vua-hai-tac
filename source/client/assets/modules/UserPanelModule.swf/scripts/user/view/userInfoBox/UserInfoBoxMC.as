package user.view.userInfoBox
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class UserInfoBoxMC extends UISprite
   {
      
      public var head_bg_pos:UISkin;
      
      public var user_bg_pos:Sprite;
      
      public var head_pos:UISprite;
      
      public var txt_lv:Label;
      
      public var txt_name:Label;
      
      public var txt_belly:ValueSprite;
      
      public var txt_gold:ValueSprite;
      
      public var txt_experence:ValueSprite;
      
      public var txt_pretige:ValueSprite;
      
      public var btn_chong:Button;
      
      public var btn_libao:Button;
      
      public var btn_setUp:ImgButton;
      
      public var group_west:UISkin;
      
      public var group_north:UISkin;
      
      public var group_south:UISkin;
      
      public var token_conquer:UISprite;
      
      public var token_copyBattle:UISprite;
      
      public var token_source:UISprite;
      
      public var token_portBattle:UISprite;
      
      public var tokenBox:UIBox;
      
      public var btn_closeSound:Button;
      
      public var btn_openSound:Button;
      
      public var btn_addBlood:Button;
      
      public var btn_addMovement:Button;
      
      public var txt_move:Label;
      
      public var mc_zhandouli:Sprite;
      
      public var zdl_toolTip:ToolTipArea;
      
      public function UserInfoBoxMC()
      {
         var _loc2_:UISkin = null;
         super();
         this.user_bg_pos = new Sprite();
         this.user_bg_pos.addChild(UIManager.getUISkin("userBox_bg"));
         this.user_bg_pos.x = 14;
         this.user_bg_pos.y = 12.45;
         addChild(this.user_bg_pos);
         this.head_pos = new UISprite();
         this.head_pos.x = 50;
         this.head_pos.y = 35;
         addChild(this.head_pos);
         this.btn_closeSound = new Button("",null,22,UIManager.getMultiUISkin("sound_close"));
         this.btn_closeSound.x = 10;
         this.btn_closeSound.y = 89;
         addChild(this.btn_closeSound);
         this.btn_closeSound.visible = false;
         this.btn_openSound = new Button("",null,22,UIManager.getMultiUISkin("sound_open"));
         this.btn_openSound.x = 10;
         this.btn_openSound.y = 89;
         addChild(this.btn_openSound);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_12");
         _loc1_.x = 105;
         _loc1_.y = 0;
         addChild(_loc1_);
         this.mc_zhandouli = new Sprite();
         this.mc_zhandouli.x = 150;
         this.mc_zhandouli.y = 3;
         addChild(this.mc_zhandouli);
         this.zdl_toolTip = new ToolTipArea(100,22);
         this.zdl_toolTip.x = 150;
         this.zdl_toolTip.y = 3;
         addChild(this.zdl_toolTip);
         this.btn_addBlood = new Button("",null,11,UIManager.getMultiUISkin("user_addBlood"));
         this.btn_addBlood.x = 93;
         this.btn_addBlood.y = 83;
         addChild(this.btn_addBlood);
         this.btn_addMovement = new Button("",null,11,UIManager.getMultiUISkin("user_addExecution"));
         this.btn_addMovement.x = 226;
         this.btn_addMovement.y = 85.5;
         addChild(this.btn_addMovement);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFF293_14px,[FilterLib.glow_0x000000]);
         this.txt_lv.autoSize = "right";
         this.txt_lv.x = 102;
         this.txt_lv.y = 26;
         this.txt_lv.width = 34;
         addChild(this.txt_lv);
         this.txt_name = new Label("",TextFormatLib.format_0xFFF293_14px,[FilterLib.glow_0x000000]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 156;
         this.txt_name.y = 26;
         this.txt_name.width = 101;
         addChild(this.txt_name);
         this.txt_move = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727_3px],false);
         this.txt_move.autoSize = TextFieldAutoSize.CENTER;
         this.txt_move.x = 161;
         this.txt_move.y = 86;
         this.txt_move.width = 55;
         this.txt_move.selectable = false;
         addChild(this.txt_move);
         _loc2_ = UIManager.getUISkin("belly");
         _loc2_.x = 116.35;
         _loc2_.y = 49.35;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("experence");
         _loc2_.x = 116.35;
         _loc2_.y = 66.85;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("gold");
         _loc2_.x = 185.3;
         _loc2_.y = 49.35;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("prestige");
         _loc2_.x = 185.3;
         _loc2_.y = 66.85;
         addChild(_loc2_);
         this.txt_belly = new ValueSprite();
         this.txt_belly.x = 129.95;
         this.txt_belly.y = 46.8;
         addChild(this.txt_belly);
         this.txt_gold = new ValueSprite();
         this.txt_gold.x = 198.95;
         this.txt_gold.y = 46.8;
         addChild(this.txt_gold);
         this.txt_experence = new ValueSprite();
         this.txt_experence.x = 129.95;
         this.txt_experence.y = 64.8;
         addChild(this.txt_experence);
         this.txt_pretige = new ValueSprite();
         this.txt_pretige.x = 198.95;
         this.txt_pretige.y = 64.8;
         addChild(this.txt_pretige);
         this.btn_chong = new Button("",null,36,UIManager.getMultiUISkin("btn_chong2"));
         this.btn_chong.x = 254;
         this.btn_chong.y = 49;
         addChild(this.btn_chong);
         this.btn_libao = new Button("",null,36,UIManager.getMultiUISkin("btn_li2"));
         this.btn_libao.x = 254;
         this.btn_libao.y = 67;
         addChild(this.btn_libao);
         this.btn_setUp = new ImgButton(UIManager.getMultiUISkin("btn_setupGoldNotice"));
         this.btn_setUp.x = 286;
         this.btn_setUp.y = 78.5;
         addChild(this.btn_setUp);
         this.group_west = UIManager.getUISkin("small_west");
         this.group_south = UIManager.getUISkin("small_south");
         this.group_north = UIManager.getUISkin("small_north");
         this.group_west.visible = this.group_south.visible = this.group_north.visible = false;
         this.group_west.x = this.group_south.x = this.group_north.x = 260;
         this.group_west.y = this.group_south.y = this.group_north.y = 10;
         addChild(this.group_west);
         addChild(this.group_south);
         addChild(this.group_north);
         this.tokenBox = new UIBox();
         this.tokenBox.x = 115;
         this.tokenBox.y = 108;
         this.tokenBox.lineSpace = 5;
         this.tokenBox.lineMaxChildrenNumber = 10;
         addChild(this.tokenBox);
         this.token_conquer = new UISprite();
         this.token_conquer.addChild(UIManager.getUISkin("conquer_token"));
         this.token_conquer.setToolTip(Globalization.getString("user.69"));
         this.token_copyBattle = new UISprite();
         this.token_copyBattle.addChild(UIManager.getUISkin("copybattle_token"));
         this.token_copyBattle.setToolTip(Globalization.getString("user.70"));
         this.token_source = new UISprite();
         this.token_source.addChild(UIManager.getUISkin("resource_token"));
         this.token_source.setToolTip(Globalization.getString("user.71"));
         this.token_portBattle = new UISprite();
         this.token_portBattle.addChild(UIManager.getUISkin("portbattle_token"));
         this.token_portBattle.setToolTip(Globalization.getString("user.72"));
      }
   }
}

import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;

class ValueSprite extends UISprite
{
   
   private var label:Label;
   
   public function ValueSprite()
   {
      super();
      this.label = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.dropShadow_0x000000]);
      addChild(this.label);
   }
   
   public function set text(param1:String) : void
   {
      this.label.text = param1;
   }
}
