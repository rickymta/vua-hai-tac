package matchPane.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ItemGain extends Sprite
   {
      
      public var round:Label;
      
      public var uname:Label;
      
      public var score:Label;
      
      public var replay:Label;
      
      public function ItemGain()
      {
         super();
         this.round = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.round.width = 170;
         this.round.autoSize = "center";
         addChild(this.round);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.x = 165;
         this.uname.width = 110;
         this.uname.autoSize = "center";
         this.uname.y = this.round.y;
         addChild(this.uname);
         this.score = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.score.x = 304;
         this.score.y = this.uname.y;
         addChild(this.score);
         this.replay = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.replay.x = 390;
         this.replay.y = this.score.y;
         addChild(this.replay);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.y = this.replay.y + 20;
         _loc1_.width = 438;
         addChild(_loc1_);
         this.replay.addEventListener(TextEvent.LINK,this.onLink);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
      
      public function showData(param1:Array, param2:int) : void
      {
         var data:Array = null;
         var arr:Array = param1;
         var times:int = param2;
         data = arr;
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
            PopUpCenter.addPopUp(LookReplayWin.NAME,_loc1_,true,true,data);
         });
         if(MainData.getInstance().userData.uid == arr[0].winer.uid)
         {
            this.uname.text = arr[0].loser.name;
         }
         else
         {
            this.uname.text = arr[0].winer.name;
         }
         if(arr[0].round == 7)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.35");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.36");
            }
         }
         else if(arr[0].round == 6)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.37");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.38");
            }
         }
         else if(arr[0].round == 5)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.39");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.40");
            }
         }
         else if(arr[0].round == 4)
         {
            if(arr[0].team == 1)
            {
               this.round.text = Globalization.getString("matchRule.41");
            }
            else
            {
               this.round.text = Globalization.getString("matchRule.42");
            }
         }
         else if(arr[0].team == 1)
         {
            this.round.text = Globalization.getString("matchRule.43");
         }
         else
         {
            this.round.text = Globalization.getString("matchRule.44");
         }
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         if(MainData.getInstance().userData.uid == param1.winer.uid)
         {
            this.uname.text = param1.loser.name;
            this.replay.htmlText = StringUtil.substitute(Globalization.getString("matchRule.2"),param1.replay);
            this.score.text = "1:0";
         }
         else
         {
            this.uname.text = param1.winer.name;
            this.replay.htmlText = StringUtil.substitute(Globalization.getString("matchRule.3"),param1.replay);
            this.score.text = "0:1";
         }
         if(param1.team == 2)
         {
            this.round.text = StringUtil.substitute(Globalization.getString("matchRule.4"),param2);
         }
         else
         {
            this.round.text = StringUtil.substitute(Globalization.getString("matchRule.5"),param2);
         }
      }
   }
}

