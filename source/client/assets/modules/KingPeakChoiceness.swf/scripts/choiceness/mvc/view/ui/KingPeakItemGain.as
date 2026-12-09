package choiceness.mvc.view.ui
{
   import choiceness.mvc.view.LookReplayInfoWin;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KingPeakItemGain extends UISprite
   {
      
      public var round:Label;
      
      public var uname:Label;
      
      public var score:Label;
      
      public var replay:Label;
      
      public var serviceName:Label;
      
      public function KingPeakItemGain()
      {
         super();
         this.round = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.round.width = 170;
         this.round.autoSize = "center";
         addChild(this.round);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.x = 280;
         this.uname.width = 110;
         this.uname.autoSize = "center";
         this.uname.y = this.round.y;
         addChild(this.uname);
         this.serviceName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.serviceName.x = 170;
         this.serviceName.width = 110;
         this.serviceName.autoSize = "center";
         this.serviceName.y = this.round.y;
         addChild(this.serviceName);
         this.score = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.score.x = 404;
         this.score.y = this.uname.y;
         addChild(this.score);
         this.replay = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.replay.x = 475;
         this.replay.y = this.score.y;
         addChild(this.replay);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.y = this.replay.y + 20;
         _loc1_.width = 517;
         addChild(_loc1_);
         this.replay.addEventListener(TextEvent.LINK,this.onLink);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
      
      public function showData(param1:Array, param2:int, param3:int, param4:int = 0, param5:int = 0) : void
      {
         var data:Array = null;
         var arr:Array = param1;
         var times:int = param2;
         var round:int = param3;
         var isSelect:int = param4;
         var count:int = param5;
         var GlArr:Array = [Globalization.getString("peakFightRank.9"),Globalization.getString("peakFightRank.10"),Globalization.getString("peakFightRank.11"),Globalization.getString("peakFightRank.12"),Globalization.getString("peakFightRank.13"),Globalization.getString("peakFightRank.14"),Globalization.getString("peakFightRank.15"),Globalization.getString("peakFightRank.16")];
         data = arr;
         this.score.text = times + ":" + (arr.length - times);
         if(arr.length > 0)
         {
            if(isSelect == 1)
            {
               if(times <= 0)
               {
                  this.replay.htmlText = Globalization.getString("matchRule.34");
               }
               else
               {
                  this.replay.htmlText = Globalization.getString("matchRule.33");
               }
               this.round.text = StringUtil.substitute(GlArr[round],count + 1);
            }
            else
            {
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
               this.round.text = GlArr[round];
            }
            this.replay.addEventListener(MouseEvent.CLICK,function():void
            {
               if(PopUpCenter.containsWin(LookReplayInfoWin.NAME))
               {
                  PopUpCenter.removePopUp(LookReplayInfoWin.NAME);
               }
               var _loc1_:LookReplayInfoWin = new LookReplayInfoWin();
               PopUpCenter.addPopUp(LookReplayInfoWin.NAME,_loc1_,false,true,data);
            });
            this.uname.text = arr[0].myself == 1 ? arr[0].uname2 : arr[0].uname1;
            this.serviceName.text = arr[0].myself == 1 ? arr[0].servername2 : arr[0].servername1;
         }
      }
   }
}

