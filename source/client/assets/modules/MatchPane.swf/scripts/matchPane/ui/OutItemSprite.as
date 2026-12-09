package matchPane.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class OutItemSprite extends Sprite
   {
      
      public static const EVENT_NAME:String = "EVENT_NAME";
      
      public var round:Label;
      
      public var server:Label;
      
      public var uname:Label;
      
      public var score:Label;
      
      public var replay:Label;
      
      public function OutItemSprite()
      {
         super();
         this.round = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.round.x = 11;
         this.round.width = 140;
         this.round.autoSize = "center";
         addChild(this.round);
         this.server = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.server.x = 152;
         this.server.y = this.round.y;
         this.server.width = 110;
         this.server.autoSize = "center";
         addChild(this.server);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.x = 258;
         this.uname.y = this.round.y;
         this.uname.width = 110;
         this.uname.autoSize = "center";
         addChild(this.uname);
         this.score = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.score.x = 385;
         this.score.y = this.uname.y;
         addChild(this.score);
         this.replay = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.replay.x = 438;
         this.replay.y = this.score.y;
         addChild(this.replay);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.y = this.round.y + 20;
         _loc1_.width = 472;
         addChild(_loc1_);
         this.replay.addEventListener(TextEvent.LINK,this.onLink);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
      
      public function showData(param1:Array, param2:int) : void
      {
         var arr:Array = param1;
         var times:int = param2;
         this.server.text = arr[0].loser.server_name;
         this.score.text = times + ":" + (arr.length - times);
         if(times < 3 && arr.length - times < 3)
         {
            this.replay.htmlText = "<u>" + Globalization.getString("Gl.106") + "</u>";
         }
         else if(times >= 3)
         {
            this.replay.htmlText = Globalization.getString("matchRule.33");
         }
         else
         {
            this.replay.htmlText = Globalization.getString("matchRule.34");
         }
         this.replay.addEventListener(MouseEvent.CLICK,function():void
         {
            var _loc1_:LookReplayWin = new LookReplayWin();
            PopUpCenter.addPopUp(LookReplayWin.NAME,_loc1_,true,true,arr);
         });
         if(MainData.getInstance().userData.uid == arr[0].winer.uid)
         {
            this.uname.text = arr[0].loser.name;
         }
         else
         {
            this.uname.text = arr[0].winer.name;
         }
         if(arr[0].round == 14)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.45");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.46");
            }
         }
         else if(arr[0].round == 13)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.47");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.48");
            }
         }
         else if(arr[0].round == 12)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.49");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.50");
            }
         }
         else if(arr[0].round == 11)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.51");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.52");
            }
         }
         else if(arr[0].team == 1)
         {
            this.round.text = Globalization.getString("matchRule.53");
         }
         else
         {
            this.round.text = Globalization.getString("matchRule.54");
         }
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         var _loc3_:int = int(Config.serverID.replace("game",""));
         if(MainData.getInstance().userData.uid == param1.winer.uid && _loc3_ == param1.winer.server_id)
         {
            this.uname.text = param1.loser.name;
            this.server.text = param1.loser.server_name;
            this.replay.htmlText = StringUtil.substitute(Globalization.getString("matchRule.2"),param1.replay);
            this.score.text = "1:0";
         }
         else
         {
            this.uname.text = param1.winer.name;
            this.server.text = param1.winer.server_name;
            this.replay.htmlText = StringUtil.substitute(Globalization.getString("matchRule.3"),param1.replay);
            this.score.text = "0:1";
         }
         if(param1.team == 2)
         {
            this.round.text = StringUtil.substitute(Globalization.getString("matchRule.28"),param2);
         }
         else
         {
            this.round.text = StringUtil.substitute(Globalization.getString("matchRule.29"),param2);
         }
      }
   }
}

