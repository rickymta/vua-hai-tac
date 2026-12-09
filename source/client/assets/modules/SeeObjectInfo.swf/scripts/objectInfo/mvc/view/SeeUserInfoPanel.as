package objectInfo.mvc.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.getDefinitionByName;
   import game.Environment;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.user.TitleManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.TitleInfoMc;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class SeeUserInfoPanel extends UISprite
   {
      
      public static const SENDCHAT:String = "sendChat";
      
      public static const ADDFRIEND:String = "addFriend";
      
      public static const ADDSHIELD:String = "addShield";
      
      public static const SEE_GUILDINFO:String = "seeGuildInfo";
      
      public var userInfoMC:SeeUserInfoMC;
      
      private var _userIcon:Icon;
      
      private var _roleManlyIcon:Icon;
      
      private var _roleManlyBottomIcon:Icon;
      
      private var _uid:int;
      
      private var _guild_id:int;
      
      private var _achievemens:Array;
      
      private var _txt_lv_name:Label;
      
      private var _txt_fight:Label;
      
      private var _uname:String;
      
      private var _hasTitle:Boolean;
      
      private var _titleID:int;
      
      private var _isGC:Boolean;
      
      public function SeeUserInfoPanel()
      {
         super();
         this.userInfoMC = new SeeUserInfoMC();
         addChild(this.userInfoMC);
         this._roleManlyBottomIcon = new Icon();
         this._roleManlyBottomIcon.x = 100;
         this._roleManlyBottomIcon.y = 280;
         this.userInfoMC.addChild(this._roleManlyBottomIcon);
         this._roleManlyBottomIcon.mouseChildren = false;
         this._roleManlyBottomIcon.mouseEnabled = false;
         this._userIcon = new Icon();
         this._userIcon.x = 100;
         this._userIcon.y = 277;
         this.userInfoMC.addChild(this._userIcon);
         this._roleManlyIcon = new Icon();
         this._roleManlyIcon.x = 100;
         this._roleManlyIcon.y = 280;
         this.userInfoMC.addChild(this._roleManlyIcon);
         this._roleManlyIcon.mouseChildren = false;
         this._roleManlyIcon.mouseEnabled = false;
         this._txt_lv_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._txt_lv_name.autoSize = "center";
         this._txt_lv_name.y = 35;
         this._txt_lv_name.x = 17;
         this._txt_lv_name.width = 150;
         this.userInfoMC.addChild(this._txt_lv_name);
         var _loc1_:UISkin = UIManager.getUISkin("seeObj_fightValue");
         _loc1_.x = 40;
         _loc1_.y = 57;
         this.userInfoMC.addChild(_loc1_);
         this._txt_fight = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._txt_fight.x = 88;
         this._txt_fight.y = 57;
         this.userInfoMC.addChild(this._txt_fight);
         this.init(false);
         this.userInfoMC.txt_title.defaultTextFormat.underline = true;
         this.userInfoMC.txt_title.addEventListener(MouseEvent.ROLL_OVER,this.roleOverGuildHandler);
         this.userInfoMC.txt_title.addEventListener(MouseEvent.ROLL_OUT,this.roleOutGuildHandler);
         this.userInfoMC.btn_addFriend.addEventListener(MouseEvent.CLICK,this.addFriendHandler);
         this.userInfoMC.btn_chat.addEventListener(MouseEvent.CLICK,this.chatHandler);
         this.userInfoMC.btn_shield.addEventListener(MouseEvent.CLICK,this.addShieldListHandler);
         this.userInfoMC.txt_guild.addEventListener(MouseEvent.CLICK,this.seeGuildHandler);
         this.userInfoMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function roleOutGuildHandler(param1:MouseEvent) : void
      {
         TitleInfoMc.hide();
      }
      
      private function roleOverGuildHandler(param1:MouseEvent) : void
      {
         if(!this._hasTitle)
         {
            return;
         }
         TitleInfoMc.setContent(this._titleID);
         TitleInfoMc.show(this.userInfoMC.localToGlobal(new Point(360,60)),0);
      }
      
      public function init(param1:Boolean) : void
      {
         this.userInfoMC.btn_addFriend.enabled = param1;
         this.userInfoMC.btn_chat.enabled = param1;
         this.userInfoMC.btn_shield.enabled = param1;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         this.userInfoMC.achieveBox.clearAllChild(this.userInfoMC.achieveBox);
         var _loc4_:int = (param1.currentPage - 1) * 4;
         var _loc5_:int = param1.currentPage * 4;
         while(_loc4_ < _loc5_)
         {
            if(this._achievemens[_loc4_])
            {
               _loc2_ = new AchieveInfoComponent();
               _loc3_ = AchievementManager.getAchievement(this._achievemens[_loc4_].achieve_id);
               if(_loc3_.name.length > 8)
               {
                  _loc2_.txt_name.text = _loc3_.name.substr(0,7) + "...";
               }
               else
               {
                  _loc2_.txt_name.text = _loc3_.name;
               }
               _loc2_.achieve.setToolTip(_loc3_.name + "\n" + _loc3_.des,UISprite.RIGHT_TOP);
               _loc2_.txt_achieve.text = _loc3_.score.toString();
               _loc2_.achieve.clear();
               _loc2_.achieve.setData(UrlManager.getAchievementImgUrl(_loc3_.icoUrl));
               this.userInfoMC.achieveBox.addChild(_loc2_);
            }
            _loc4_++;
         }
      }
      
      private function seeGuildHandler(param1:MouseEvent) : void
      {
         if(this._guild_id == 0)
         {
            return;
         }
         dispatchEvent(new DataEvent(SEE_GUILDINFO,false,false,this._guild_id.toString()));
      }
      
      private function addShieldListHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(ADDSHIELD,false,false,this._uid.toString()));
      }
      
      private function chatHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(SENDCHAT,false,false,this._uid + "_" + this._uname));
      }
      
      private function addFriendHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(ADDFRIEND,false,false,this._uid.toString()));
      }
      
      public function setData(param1:Object) : void
      {
         var groupName:String;
         var htid:int;
         var url:String;
         var modelID:String = null;
         var roleManlyLv:int = 0;
         modelID = null;
         roleManlyLv = 0;
         var roleManlyStr:String = null;
         var data:Object = param1;
         this._uid = data.uid;
         this._uname = data.uname;
         this._guild_id = data.guild_id;
         this._titleID = int(data.title);
         this._txt_lv_name.text = "LV." + data.level + "  " + data.uname;
         this._txt_fight.text = Math.floor(data.fight_force).toString();
         this.userInfoMC.txt_jobTitle.text = HeroDataUtil.indexNextTranforGetTitle(data.transferNum,data.master_htid);
         this._hasTitle = data.title != "";
         this.userInfoMC.txt_title.text = data.title == "" ? Globalization.getString("user.8") : TitleManager.getInstance().getTitleNameByID(data.title).titleName;
         this.userInfoMC.txt_guild.htmlText = data.guild_name == "" ? Globalization.getString("user.8") : "<a href=\'event:\'>" + data.guild_name + "</a>";
         this.userInfoMC.txt_location.text = data.port_id == 0 ? "" : XmlManager.seaPortConf[data.port_id].@portName;
         this.userInfoMC.txt_attack.text = data.arena_position == "" ? Globalization.getString("user.8") : data.arena_position;
         this.userInfoMC.txt_reward.text = data.reward_level.toString();
         groupName = "";
         if(data.group_id == Environment.GROUP_NORTH)
         {
            groupName = Globalization.beihai;
         }
         else if(data.group_id == Environment.GROUP_SOUTH)
         {
            groupName = Globalization.nanhai;
         }
         else if(data.group_id == Environment.GROUP_WEST)
         {
            groupName = Globalization.xihai;
         }
         else
         {
            groupName = Globalization.getString("user.8");
         }
         this.userInfoMC.txt_group.text = groupName;
         htid = int(data.master_htid);
         url = "";
         modelID = "";
         if(data.hasOwnProperty("imageDress") && data.imageDress != 0)
         {
            modelID = HeroImageDressADT.getImageDressMaterial(data.imageDress,htid);
         }
         else
         {
            modelID = HeroDataUtil.getHeroModelid(htid);
         }
         url = modelID + ".swf";
         Core.dataLib.load([UrlManager.getHeroModelSWF(url)],function loadedHandler():void
         {
            if(_isGC)
            {
               return;
            }
            _userIcon.clear();
            _userIcon.setData(new (getDefinitionByName(modelID + "_stand") as Class)());
         });
         if(data.hasOwnProperty("master_haki_id") && data.master_haki_id > 0)
         {
            roleManlyLv = int(data.master_haki_id);
            roleManlyStr = UrlManager.getHeroModelSWF("roleManlyEffect" + roleManlyLv + ".swf");
            if(roleManlyLv > 0)
            {
               Core.dataLib.load([roleManlyStr],function loadedHandler():void
               {
                  if(_isGC)
                  {
                     return;
                  }
                  _roleManlyIcon.clear();
                  _roleManlyBottomIcon.clear();
                  var _loc1_:Array = HeroDataUtil.getRoleManlyEffectArr(roleManlyLv);
                  _roleManlyIcon.setData(new (getDefinitionByName(_loc1_[0]) as Class)());
                  _roleManlyBottomIcon.setData(new (getDefinitionByName(_loc1_[1]) as Class)());
               });
            }
         }
         else
         {
            this._roleManlyIcon.clear();
            this._roleManlyBottomIcon.clear();
         }
         this._achievemens = data.show_achieve;
         this.userInfoMC.btn_page.init(1,Math.ceil(this._achievemens.length / 4));
         this.userInfoMC.btn_page.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
      }
      
      override public function dispose() : void
      {
         this._userIcon.clear();
         this._isGC = true;
         super.dispose();
      }
   }
}

