package user.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.modules.town.view.HeroAvatar;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class UserInfoBoard extends UISprite
   {
      
      private var userInfoBoard:Sprite;
      
      private var userIcon:HeroAvatar;
      
      private var label_vip:Label;
      
      public var roleAffect:MovieClip;
      
      public var roleUpAffect:MovieClip;
      
      private var label_userName:Label;
      
      public var sp:UISprite;
      
      private var battle_txt:Label;
      
      private var gold_txt:Label;
      
      private var beili_txt:Label;
      
      private var experience_txt:Label;
      
      private var prestige_txt:Label;
      
      private var ship_txt:Label;
      
      private var group_txt:Label;
      
      private var jobTitle_txt:Label;
      
      private var achieveTitle_txt:Label;
      
      public var btn_changeTitle:Button;
      
      public var btn_changeRole:Button;
      
      public var btn_changeCamp:Button;
      
      public var btn_changeName:Button;
      
      private var guild_txt:Label;
      
      private var vipUI:UISkin;
      
      private var power_txt:Label;
      
      public function UserInfoBoard()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 9;
         _loc1_.y = 8;
         addChild(_loc1_);
         _loc1_.setSize(427,396);
         var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
         _loc2_.setSize(179,225);
         _loc2_.x = 25;
         _loc2_.y = 26;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("reward_bg_2");
         _loc2_.x = 27;
         _loc2_.y = 28;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("VIP");
         _loc3_.x = 27;
         _loc3_.y = 28;
         addChild(_loc3_);
         this.label_vip = new Label("",TextFormatLib.format_0xFFFCB3_9px,[FilterLib.glow_0xFFBA00_5px]);
         this.label_vip.x = 56;
         this.label_vip.y = 30;
         addChild(this.label_vip);
         this.sp = new UISprite();
         this.sp.x = 33;
         this.sp.y = 50;
         addChild(this.sp);
         this.sp.buttonMode = true;
         this.label_userName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_userName.autoSize = "center";
         this.label_userName.x = 26;
         this.label_userName.y = 50;
         this.label_userName.width = 176;
         addChild(this.label_userName);
         this.userInfoBoard = new Sprite();
         this.userInfoBoard.x = 234;
         this.userInfoBoard.y = 37;
         addChild(this.userInfoBoard);
         this.initUserInfo();
      }
      
      private function initUserInfo() : void
      {
         var _loc11_:UISkin = null;
         var _loc1_:uint = 0;
         while(_loc1_ < 8)
         {
            _loc11_ = UIManager.getUISkin("text_bg");
            _loc11_.setSize(200,26);
            _loc11_.y = _loc1_ * 36;
            this.userInfoBoard.addChild(_loc11_);
            _loc1_++;
         }
         var _loc2_:Label = new Label(Globalization.getString("user.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 4;
         _loc2_.y = 187;
         this.userInfoBoard.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("user.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 4;
         _loc3_.y = 41;
         this.userInfoBoard.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("user.47"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 4;
         _loc4_.y = 5;
         this.userInfoBoard.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("user.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 4;
         _loc5_.y = 77;
         this.userInfoBoard.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("user.17"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 4;
         _loc6_.y = 114;
         this.userInfoBoard.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("user.18"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 4;
         _loc7_.y = 149;
         this.userInfoBoard.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("user.16"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 4;
         _loc8_.y = 223;
         this.userInfoBoard.addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("user.74"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 4;
         _loc9_.y = 259;
         this.userInfoBoard.addChild(_loc9_);
         this.battle_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.battle_txt.autoSize = TextFieldAutoSize.CENTER;
         this.battle_txt.x = 70;
         this.battle_txt.y = 77;
         this.battle_txt.width = 126;
         this.userInfoBoard.addChild(this.battle_txt);
         this.gold_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.gold_txt.autoSize = TextFieldAutoSize.CENTER;
         this.gold_txt.x = 70;
         this.gold_txt.y = 223;
         this.gold_txt.width = 126;
         this.userInfoBoard.addChild(this.gold_txt);
         this.power_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.power_txt.autoSize = TextFieldAutoSize.CENTER;
         this.power_txt.x = 70;
         this.power_txt.y = 259;
         this.power_txt.width = 126;
         this.userInfoBoard.addChild(this.power_txt);
         this.beili_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.beili_txt.autoSize = TextFieldAutoSize.CENTER;
         this.beili_txt.x = 70;
         this.beili_txt.y = 114;
         this.beili_txt.width = 126;
         this.userInfoBoard.addChild(this.beili_txt);
         this.experience_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.experience_txt.autoSize = TextFieldAutoSize.CENTER;
         this.experience_txt.x = 70;
         this.experience_txt.y = 149;
         this.experience_txt.width = 126;
         this.userInfoBoard.addChild(this.experience_txt);
         this.prestige_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.prestige_txt.autoSize = TextFieldAutoSize.CENTER;
         this.prestige_txt.x = 70;
         this.prestige_txt.y = 187;
         this.prestige_txt.width = 126;
         this.userInfoBoard.addChild(this.prestige_txt);
         this.ship_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.ship_txt.autoSize = TextFieldAutoSize.CENTER;
         this.ship_txt.x = 70;
         this.ship_txt.y = 41;
         this.ship_txt.width = 126;
         this.userInfoBoard.addChild(this.ship_txt);
         this.group_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.group_txt.autoSize = TextFieldAutoSize.CENTER;
         this.group_txt.x = 70;
         this.group_txt.y = 5;
         this.group_txt.width = 126;
         this.userInfoBoard.addChild(this.group_txt);
         var _loc10_:UISkin = UIManager.getUISkin("text_bg");
         _loc10_.setSize(200,27);
         _loc10_.x = 13;
         _loc10_.y = 274;
         addChild(_loc10_);
         _loc11_ = UIManager.getUISkin("title_bg_2");
         _loc11_.setSize(60,26);
         _loc11_.x = 13;
         _loc11_.y = 274;
         addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.getString("user.14"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc12_.x = 26;
         _loc12_.y = 278;
         addChild(_loc12_);
         this.guild_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.guild_txt.x = 106;
         this.guild_txt.y = 280;
         addChild(this.guild_txt);
         _loc10_ = UIManager.getUISkin("text_bg");
         _loc10_.setSize(200,27);
         _loc10_.x = 13;
         _loc10_.y = 313;
         addChild(_loc10_);
         _loc11_ = UIManager.getUISkin("title_bg_2");
         _loc11_.setSize(60,26);
         _loc11_.x = 13;
         _loc11_.y = 313;
         addChild(_loc11_);
         var _loc13_:Label = new Label(Globalization.getString("user.19"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc13_.x = 26;
         _loc13_.y = 317;
         addChild(_loc13_);
         this.jobTitle_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.jobTitle_txt.x = 106;
         this.jobTitle_txt.y = 317;
         addChild(this.jobTitle_txt);
         _loc10_ = UIManager.getUISkin("text_bg");
         _loc10_.setSize(200,27);
         _loc10_.x = 13;
         _loc10_.y = 352;
         addChild(_loc10_);
         _loc11_ = UIManager.getUISkin("title_bg_2");
         _loc11_.setSize(60,26);
         _loc11_.x = 13;
         _loc11_.y = 352;
         addChild(_loc11_);
         var _loc14_:Label = new Label(Globalization.getString("user.20"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc14_.x = 26;
         _loc14_.y = 356;
         addChild(_loc14_);
         this.achieveTitle_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.achieveTitle_txt.x = 106;
         this.achieveTitle_txt.y = 359;
         addChild(this.achieveTitle_txt);
         this.btn_changeTitle = new Button(Globalization.getString("user.57"),TextFormatLib.format_0xFFB932_12px,80);
         this.btn_changeTitle.x = 240;
         this.btn_changeTitle.y = 352;
         this.btn_changeTitle.enabled = false;
         addChild(this.btn_changeTitle);
         this.btn_changeCamp = new Button(Globalization.getString("GroupSwitch.1"),TextFormatLib.format_0xFFB932_12px,80);
         this.btn_changeCamp.x = 240;
         this.btn_changeCamp.y = 320;
         this.btn_changeCamp.enabled = false;
         addChild(this.btn_changeCamp);
         this.btn_changeRole = new Button(Globalization.getString("changeRoleWord.23"),TextFormatLib.format_0xFFB932_12px,80);
         this.btn_changeRole.x = 330;
         this.btn_changeRole.y = 320;
         this.btn_changeRole.enabled = false;
         addChild(this.btn_changeRole);
         this.btn_changeName = new Button(Globalization.getString("changeName.19"),TextFormatLib.format_0xFFB932_12px,80);
         this.btn_changeName.x = 330;
         this.btn_changeName.y = 352;
         this.btn_changeName.enabled = false;
         addChild(this.btn_changeName);
      }
      
      public function setInfo(param1:UserData, param2:String, param3:int, param4:String, param5:int) : void
      {
         var _loc10_:* = undefined;
         var _loc11_:int = 0;
         this.btn_changeTitle.enabled = true;
         this.btn_changeCamp.enabled = true;
         this.btn_changeName.enabled = true;
         this.btn_changeRole.enabled = true;
         this.label_userName.text = "Lv." + param3 + "   " + param1.uname;
         var _loc6_:String = Globalization.getString("user.8");
         this.group_txt.text = this.getGroup(param1.group_id);
         this.guild_txt.text = param1.guild_name;
         this.ship_txt.text = param2 == "" ? _loc6_ : param2;
         this.prestige_txt.text = param1.prestige_num.toString();
         this.experience_txt.text = param1.experience_num.toString();
         this.beili_txt.text = param1.belly_num.toString();
         this.gold_txt.text = param1.gold_num.toString();
         this.power_txt.text = param5.toString();
         this.label_vip.text = param1.vip.toString();
         this.battle_txt.text = param1.atk_value.toString();
         this.jobTitle_txt.text = param4;
         this.updateTitle(param1.title);
         var _loc7_:int = int(MainData.getInstance().groupData.roleModle.territoryLv);
         if(this.roleAffect)
         {
            this.roleAffect.gotoAndStop(1);
            this.roleAffect.parent && this.roleAffect.parent.removeChild(this.roleAffect);
            this.roleAffect = null;
         }
         if(_loc7_ > 0)
         {
            this.roleAffect = AssetManager.getMc(HeroDataUtil.getRoleManlyEffectArr(_loc7_)[1]);
            this.roleAffect.x = 115;
            this.roleAffect.y = 230;
            addChild(this.roleAffect);
         }
         if(this.userIcon)
         {
            this.removeChild(this.userIcon);
         }
         this.userIcon = new HeroAvatar();
         this.userIcon.x = 100;
         this.userIcon.y = 217;
         addChild(this.userIcon);
         if(this.roleUpAffect)
         {
            this.roleUpAffect.gotoAndStop(1);
            this.roleUpAffect.parent && this.roleUpAffect.parent.removeChild(this.roleUpAffect);
            this.roleUpAffect = null;
         }
         if(_loc7_ > 0)
         {
            this.roleUpAffect = AssetManager.getMc(HeroDataUtil.getRoleManlyEffectArr(_loc7_)[0]);
            this.roleUpAffect.x = 115;
            this.roleUpAffect.y = 230;
            addChild(this.roleUpAffect);
         }
         var _loc8_:Array = MainData.getInstance().userData.imageDress;
         var _loc9_:Array = [];
         for each(_loc10_ in _loc8_)
         {
            _loc9_.push({"template_id":_loc10_.template_id});
         }
         _loc11_ = int(GlobalDataManager.instance.heroInfo.roleTemplateID);
         this.userIcon.init(RolesManager.instance.getRolesImgIDByID(param1.utid),"",_loc9_,_loc11_);
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc12_:int = int(MainData.getInstance().userData.vip);
         if(_loc12_ != 0)
         {
            this.vipUI = UIManager.getUISkin("TownRoleVipIcon6");
            this.sp.addChild(this.vipUI);
         }
         if(MainData.getInstance().userData.show_vip == 0)
         {
            this.sp.filters = [FilterLib.enbaleFilter];
            this.sp.setToolTip(Globalization.getString("UserPanelBox.2"));
         }
         else
         {
            this.sp.filters = [];
            this.sp.setToolTip(Globalization.getString("UserPanelBox.1"));
         }
      }
      
      public function updateGroup(param1:int) : void
      {
         if(param1 == 0)
         {
            this.group_txt.text = "";
         }
         else
         {
            this.group_txt.text = this.getGroup(param1);
         }
      }
      
      public function updateTitle(param1:int) : void
      {
         if(param1 == 0)
         {
            this.achieveTitle_txt.text = "";
         }
         else
         {
            this.achieveTitle_txt.text = TitleManager.getInstance().getTitleNameByID(param1).titleName;
         }
      }
      
      public function updateUname(param1:UserData) : void
      {
         this.label_userName.text = "Lv." + MainData.getInstance().groupData.roleModle.level + "   " + param1.uname;
      }
      
      private function getGroup(param1:int) : String
      {
         switch(param1)
         {
            case Environment.GROUP_WEST:
               this.btn_changeCamp.visible = true;
               return Globalization.xihai;
            case Environment.GROUP_NORTH:
               this.btn_changeCamp.visible = true;
               return Globalization.beihai;
            case Environment.GROUP_SOUTH:
               this.btn_changeCamp.visible = true;
               return Globalization.nanhai;
            default:
               this.btn_changeCamp.visible = false;
               return Globalization.getString("user.8");
         }
      }
   }
}

