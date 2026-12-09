package ChallengeGuild.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeGuildGainsItem extends UISprite
   {
      
      public var round:Label;
      
      public var server:Label;
      
      public var uname:Label;
      
      public var result:Label;
      
      public var replay:Label;
      
      public var mold:int;
      
      public var groupData:Object;
      
      private var teamData:Object;
      
      public function ChallengeGuildGainsItem()
      {
         super();
         this.round = new Label("",TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         this.round.width = 110;
         this.round.autoSize = "center";
         this.addChild(this.round);
         this.uname = new Label("",TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         this.uname.x = 110;
         this.uname.width = 90;
         this.uname.autoSize = "center";
         this.addChild(this.uname);
         this.server = new Label("",TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         this.server.x = 196;
         this.server.width = 110;
         this.server.autoSize = "center";
         this.addChild(this.server);
         this.result = new Label("",TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         this.result.x = 309;
         this.result.width = 60;
         this.result.autoSize = "center";
         this.addChild(this.result);
         this.replay = new Label("",TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         this.replay.x = 368;
         this.replay.width = 90;
         this.replay.autoSize = "center";
         this.replay.buttonMode = true;
         this.addChild(this.replay);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.y = this.round.y + 20;
         _loc1_.width = 458;
         this.addChild(_loc1_);
      }
      
      public function setTeamData(param1:Object) : void
      {
         this.teamData = param1;
         if(param1.rank == 4)
         {
            this.round.text = Globalization.getString("arenaChallenge.11");
         }
         else if(param1.rank == 2)
         {
            this.round.text = Globalization.getString("arenaChallenge.12");
         }
         else
         {
            this.round.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.10"),param1.rank,param1.rank / 2);
         }
         if(param1.hasOwnProperty("team_name"))
         {
            this.uname.text = param1.team_name;
            this.server.text = param1.server_name;
            this.result.htmlText = param1.win ? Globalization.getString("ChallageGuildMatch.11") : (this.result.htmlText = Globalization.getString("ChallageGuildMatch.12"));
            this.replay.htmlText = Globalization.getString("ChallageGuildMatch.13");
            this.replay.addEventListener(MouseEvent.CLICK,this.onTeamView);
         }
         else
         {
            this.uname.htmlText = StringUtil.substitute(Globalization.getString("arenaChallenge.22"),"");
            this.result.htmlText = Globalization.getString("ChallageGuildMatch.11");
         }
      }
      
      protected function onTeamView(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS,{
            "index":this.teamData.index,
            "key":this.teamData.key
         });
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_CHALLENGERANKGAINS,ModuleParams.act_Close));
      }
      
      private function onReplayHandler(param1:MouseEvent) : void
      {
         var _loc2_:ChallengeGuildGainsReplayMassWin = null;
         var _loc3_:ChallengeGuildGainsReplayWin = null;
         if(this.mold == 1)
         {
            _loc2_ = new ChallengeGuildGainsReplayMassWin();
            PopUpCenter.addPopUp(ChallengeGuildGainsReplayMassWin.NAME,_loc2_,true,true,this.groupData);
         }
         else
         {
            _loc3_ = new ChallengeGuildGainsReplayWin();
            PopUpCenter.addPopUp(ChallengeGuildGainsReplayWin.NAME,_loc3_,true,true,this.groupData);
         }
      }
      
      public function setRankData(param1:Object) : void
      {
         var _loc4_:* = undefined;
         this.mold = 2;
         this.groupData = param1.value;
         var _loc2_:Array = MainData.getInstance().userData.all_servers;
         this.round.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.10"),param1.rank,param1.rank / 2);
         if(param1.value.guild_id == MainData.getInstance().guildData.guild_id && _loc2_.indexOf(param1.value.guild_server_id) != -1)
         {
            this.uname.text = param1.value.re_guild_name;
            this.server.text = param1.value.re_guild_server_name;
         }
         else
         {
            this.uname.text = param1.value.guild_name;
            this.server.text = param1.value.guild_server_name;
         }
         var _loc3_:Boolean = false;
         for(_loc4_ in param1.value.va_guild_info)
         {
            if(_loc4_ == "winner")
            {
               if(param1.value.va_guild_info.winner.guild_id == MainData.getInstance().guildData.guild_id && _loc2_.indexOf(param1.value.va_guild_info.winner.guild_server_id) != -1)
               {
                  this.result.htmlText = Globalization.getString("ChallageGuildMatch.11");
               }
               else
               {
                  this.result.htmlText = Globalization.getString("ChallageGuildMatch.12");
               }
               _loc3_ = true;
            }
         }
         if(!_loc3_)
         {
            this.result.htmlText = "";
         }
         this.replay.htmlText = Globalization.getString("ChallageGuildMatch.13");
         this.replay.addEventListener(MouseEvent.CLICK,this.onReplayHandler);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         this.mold = 1;
         var _loc3_:Array = MainData.getInstance().userData.all_servers;
         if(param1.winer.guild_id == MainData.getInstance().guildData.guild_id && _loc3_.indexOf(param1.winer.server_id) != -1)
         {
            this.uname.text = param1.loser.guild_name;
            this.server.text = param1.loser.server_name;
            this.result.htmlText = Globalization.getString("ChallageGuildMatch.11");
         }
         else
         {
            this.uname.text = param1.winer.guild_name;
            this.server.text = param1.winer.server_name;
            this.result.htmlText = Globalization.getString("ChallageGuildMatch.12");
         }
         this.round.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.14"),param2);
         this.groupData = param1;
         this.replay.htmlText = Globalization.getString("ChallageGuildMatch.13");
         this.replay.addEventListener(MouseEvent.CLICK,this.onReplayHandler);
      }
   }
}

