package teamguildchallenge.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import teamguildchallenge.proxy.GuildFightInfo;
   import util.Globalization;
   import util.createLabel;
   
   public class CheerGuildsWin extends PopUpWindow
   {
      
      public static const NAME:String = "teamguildchallenge.view.CheerGuildsWin";
      
      public static const LOOK_Guild_FIGHTINFO:String = "lookGuildFightInfo";
      
      public var btn_cheer:Button;
      
      public var btn_seeVSInfo:Button;
      
      private var icon1:IconSprite;
      
      private var icon2:IconSprite;
      
      private var txt_costBelly:Label;
      
      private var cheeredSkin:UISkin;
      
      private var txt_notice:Label;
      
      private var btn_left:RadioButton;
      
      private var btn_right:RadioButton;
      
      public function CheerGuildsWin()
      {
         super(314,378);
         setTitleImageData(AssetManager.getImgData("serviceWar_cheerTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(292,192);
         _loc1_.x = 6;
         pane.addChild(_loc1_);
         this.icon1 = new IconSprite("cheerUser");
         this.icon1.x = 18;
         this.icon1.y = 12;
         pane.addChild(this.icon1);
         _loc1_ = UIManager.getUISkin("serviceWar_VS");
         _loc1_.x = 132;
         _loc1_.y = 32;
         pane.addChild(_loc1_);
         this.icon2 = new IconSprite("cheerUser");
         this.icon2.x = 178;
         this.icon2.y = 12;
         pane.addChild(this.icon2);
         _loc1_ = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(286,68);
         _loc1_.x = 6;
         _loc1_.y = 227;
         pane.addChild(_loc1_);
         this.txt_costBelly = createLabel("",34,232,236,pane,"left",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],true,true);
         this.txt_notice = createLabel("",34,250,236,pane,"center",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false,false);
         this.txt_notice.text = ResourceManager.getInstance().getString("Globalization","TeamChallengeModule.28");
         this.txt_notice.visible = false;
         this.btn_cheer = new Button(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.13"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.btn_cheer.x = 120;
         this.btn_cheer.y = 302;
         pane.addChild(this.btn_cheer);
         this.btn_cheer.addEventListener(MouseEvent.CLICK,this.cheerHandler);
      }
      
      private function seeVSInfoHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS,{
            "guild1":this.icon1.id,
            "server1":this.icon1.guild_server_id,
            "show_server1":this.icon1.server_id,
            "guild2":this.icon2.id,
            "server2":this.icon2.guild_server_id,
            "show_server2":this.icon2.server_id
         });
      }
      
      private function cheerHandler(param1:MouseEvent) : void
      {
         if(!this.icon1.radio.isCheck && !this.icon2.radio.isCheck)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.14"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!this.icon1.radio.isCheck && !this.icon2.radio.isCheck)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","TeamChallengeModule.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:IconSprite = this.icon1.radio.isCheck ? this.icon1 : this.icon2;
         dispatchEvent(new BaseEvent(DataEvent.DATA,{
            "leaderId":_loc2_.id,
            "server_id":_loc2_.server_id
         }));
      }
      
      public function setData(param1:GuildFightInfo, param2:GuildFightInfo, param3:int, param4:Boolean, param5:int, param6:int, param7:int, param8:int, param9:Boolean) : void
      {
         var prize:XML = null;
         var prizeInfo:String = null;
         var lv:int = 0;
         var team1:GuildFightInfo = param1;
         var team2:GuildFightInfo = param2;
         var costBelly:int = param3;
         var hadCheered:Boolean = param4;
         var cheerID:int = param5;
         var cheerServerID:int = param6;
         var rank:int = param7;
         var cheerPrizeID:int = param8;
         var canCheer:Boolean = param9;
         this.icon1.setData(team1,rank);
         this.icon2.setData(team2,rank);
         prize = XmlManager.getXml("leitai_jiangli").children().(@ID == cheerPrizeID)[0];
         prizeInfo = "";
         if(!canCheer)
         {
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.16");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            this.txt_costBelly.text = "";
            this.setCheeredInfo(cheerID,cheerServerID);
            return;
         }
         this.txt_notice.visible = false;
         lv = int(MainData.getInstance().groupData.roleModle.level);
         prizeInfo += int(prize.@reward_belly) != 0 ? StringUtil.substitute(Globalization.getString("sign.5"),int(prize.@reward_belly) * lv) + "，" : "";
         prizeInfo += int(prize.@reward_experience) != 0 ? StringUtil.substitute(Globalization.getString("sign.6"),int(prize.@reward_experience) * lv) + "，" : "";
         prizeInfo += int(prize.@reward_prestige) != 0 ? StringUtil.substitute(Globalization.getString("sign.11"),int(prize.@reward_prestige)) + "，" : "";
         prizeInfo += int(prize.@reward_honour) != 0 ? StringUtil.substitute(Globalization.getString("mail1601_4"),int(prize.@reward_honour)) : "";
         if(prizeInfo.charAt(prizeInfo.length - 1) == "，")
         {
            prizeInfo = prizeInfo.substr(0,prizeInfo.length - 1);
         }
         this.txt_costBelly.htmlText = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","TeamChallengeModule.27"),prizeInfo);
         if(cheerID == 0)
         {
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.16");
            this.btn_cheer.enabled = true;
            return;
         }
         this.setCheeredInfo(cheerID,cheerServerID);
      }
      
      public function updateCheerInfo(param1:Object) : void
      {
         if(this.icon1.id == param1.team_leader && this.icon1.server_id == param1.serverid || this.icon2.id == param1.team_leader && this.icon2.server_id == param1.serverid)
         {
            this.setCheeredInfo(param1.team_leader,param1.serverid);
         }
      }
      
      private function setCheeredInfo(param1:int, param2:int) : void
      {
         this.cheeredSkin && this.cheeredSkin.parent && this.cheeredSkin.parent.removeChild(this.cheeredSkin);
         if(this.icon1.id == param1 && this.icon1.server_id == param2 || this.icon2.id == param1 && this.icon2.server_id == param2)
         {
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.17");
            this.btn_cheer.enabled = false;
            this.cheeredSkin = this.cheeredSkin || UIManager.getUISkin("serviceWar_bjCheered");
            this.cheeredSkin.x = this.icon1.id == param1 && this.icon1.server_id == param2 ? Number(this.icon1.x) : Number(this.icon2.x);
            this.cheeredSkin.y = this.icon1.y - 16;
            pane.addChild(this.cheeredSkin);
            if(this.icon1.id == param1 && this.icon1.server_id == param2)
            {
               this.icon1.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else
            {
               this.icon2.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
         }
      }
   }
}

import flash.display.Sprite;
import game.data.group.HeroDataUtil;
import game.manager.UIManager;
import game.manager.UrlManager;
import game.manager.XmlManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.button.RadioButton;
import mmo.ui.control.label.Label;
import teamguildchallenge.proxy.GuildFightInfo;
import util.Globalization;
import util.createLabel;

class IconSprite extends Sprite
{
   
   public var icon1:Icon;
   
   public var txt_name:Label;
   
   public var txt_lv:Label;
   
   public var txt_fight:Label;
   
   public var radio:RadioButton;
   
   public var id:int;
   
   public var server_id:int;
   
   public var guild_server_id:int;
   
   public var data:GuildFightInfo;
   
   public function IconSprite(param1:String)
   {
      super();
      var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
      _loc2_.x = 19;
      addChild(_loc2_);
      this.icon1 = new Icon();
      this.icon1.x = 19;
      addChild(this.icon1);
      _loc2_ = UIManager.getUISkin("train_bg");
      _loc2_.setSize(106,86);
      _loc2_.y = 80;
      addChild(_loc2_);
      this.txt_name = createLabel("",0,88,106,this,"center");
      createLabel(Globalization.getString("ServiceChallenge.24"),8,134,0,this);
      this.txt_fight = createLabel("",45,134,0,this);
      _loc2_ = UIManager.getUISkin("text_bg_11");
      _loc2_.setSize(56,22);
      _loc2_.x = 40;
      _loc2_.y = 187;
      addChild(_loc2_);
      this.radio = new RadioButton(Globalization.getString("challenge.33"),TextFormatLib.format_0xFFB932_12px,param1,false,UIManager.getMultiUISkin("btn_radio2"));
      this.radio.x = 12;
      this.radio.y = 188;
      this.radio.gap = 24;
      addChild(this.radio);
   }
   
   public function setData(param1:GuildFightInfo, param2:int) : void
   {
      var _loc3_:Object = null;
      var _loc4_:* = undefined;
      var _loc5_:XML = null;
      var _loc6_:String = null;
      var _loc7_:int = 0;
      if(!param1)
      {
         this.radio.enabled = false;
         return;
      }
      for(_loc4_ in param1.data.team_members)
      {
         if(_loc4_ == param1.leaderId)
         {
            _loc3_ = param1.data.team_members[_loc4_];
            break;
         }
      }
      _loc5_ = XmlManager.roleConfHash[_loc3_.utid];
      _loc6_ = HeroDataUtil.indexHeroBigHeadImgBytid(int(_loc5_.@htid));
      this.icon1.setData(UrlManager.getHeroUrl(_loc6_));
      this.data = param1;
      this.txt_name.text = param1.teamName;
      _loc7_ = 0;
      for each(_loc4_ in param1.data.team_members)
      {
         _loc7_ += _loc4_.fight_force;
      }
      this.txt_fight.text = _loc7_.toString();
      this.id = param1.leaderId;
      this.server_id = param1.server_id;
   }
}
