package ChallengeGuild.view
{
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeGuildGainsReplayItem extends UISprite
   {
      
      public var roundNum:Label;
      
      public var personName:Label;
      
      public var armsName:Label;
      
      public var result:Label;
      
      public var replay:Label;
      
      private var isSelf:int = 0;
      
      public function ChallengeGuildGainsReplayItem()
      {
         super();
         this.roundNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.roundNum.width = 55;
         this.roundNum.autoSize = "center";
         this.addChild(this.roundNum);
         this.personName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.personName.x = 56;
         this.personName.width = 90;
         this.personName.autoSize = "center";
         this.addChild(this.personName);
         this.armsName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.armsName.x = 146;
         this.armsName.width = 90;
         this.armsName.autoSize = "center";
         this.addChild(this.armsName);
         this.result = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.result.x = 236;
         this.result.width = 65;
         this.result.autoSize = "center";
         this.addChild(this.result);
         this.replay = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.replay.x = 301;
         this.replay.width = 88;
         this.replay.autoSize = "center";
         this.replay.buttonMode = true;
         this.addChild(this.replay);
         this.replay.addEventListener(TextEvent.LINK,this.onLink);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.x = 3;
         _loc1_.y = this.replay.y + 20;
         _loc1_.width = 387;
         this.addChild(_loc1_);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
      
      public function setData(param1:Object, param2:int, param3:Object) : void
      {
         this.roundNum.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.15"),param2);
         var _loc4_:Array = MainData.getInstance().userData.all_servers;
         if(param3.guild_id_01 == MainData.getInstance().guildData.guild_id && _loc4_.indexOf(param3.server_id_01) != -1)
         {
            this.isSelf = 1;
         }
         else
         {
            this.isSelf = 2;
         }
         if(param1.attacker == this.isSelf)
         {
            if(param1.win)
            {
               this.result.htmlText = Globalization.getString("ChallageGuildMatch.11");
            }
            else
            {
               this.result.htmlText = Globalization.getString("ChallageGuildMatch.12");
            }
            this.personName.text = param1.attacker_uname;
            this.armsName.text = param1.defender_uname;
         }
         else
         {
            if(param1.win)
            {
               this.result.htmlText = Globalization.getString("ChallageGuildMatch.12");
            }
            else
            {
               this.result.htmlText = Globalization.getString("ChallageGuildMatch.11");
            }
            this.personName.text = param1.defender_uname;
            this.armsName.text = param1.attacker_uname;
         }
         this.replay.htmlText = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.16"),param1.brid);
      }
   }
}

