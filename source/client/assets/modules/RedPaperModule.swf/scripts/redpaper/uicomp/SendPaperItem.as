package redpaper.uicomp
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class SendPaperItem extends UISprite
   {
      
      private var goldNum:Label;
      
      private var paperSkin:UISkin;
      
      public var againSend:Button;
      
      private var paperUid:int;
      
      private var paperType:int;
      
      private var paperGold:int;
      
      private var channelSk:UISkin;
      
      private var channelType:int;
      
      private var sendItemBg:UISkin;
      
      public function SendPaperItem()
      {
         super();
         this.sendItemBg = UIManager.getUISkin("text_bg_3");
         this.sendItemBg.setSize(230,35);
         addChild(this.sendItemBg);
         this.goldNum = new Label("",TextFormatLib.format_0xffed89_12px);
         addChild(this.goldNum);
         this.againSend = new Button(Globalization.getString("redPaper.31"),TextFormatLib.format_0xffed89_12px,70);
         addChild(this.againSend);
         this.againSend.x = this.sendItemBg.x + 172;
         this.againSend.y = this.sendItemBg.y + 1;
         this.againSend.addEventListener(MouseEvent.CLICK,this.sendPaperAgainHandler);
      }
      
      public function updataLb(param1:Object, param2:int) : void
      {
         this.paperUid = param2;
         this.paperType = param1.type;
         this.paperGold = param1.totalGold;
         this.channelType = param1.location;
         this.goldNum.text = this.paperGold + Globalization.getString("Gl.43");
         this.goldNum.x = this.sendItemBg.x + 105;
         this.goldNum.y = this.sendItemBg.y + 7;
         if(this.paperType == 1)
         {
            this.paperSkin = UIManager.getUISkin("RedPu");
            this.paperSkin.x = this.sendItemBg.x + 9;
         }
         else
         {
            this.paperSkin = UIManager.getUISkin("RedPin");
            this.paperSkin.x = this.sendItemBg.x + 10;
         }
         this.paperSkin.y = this.sendItemBg.y + 5;
         if(this.channelType == 1)
         {
            this.channelSk = UIManager.getUISkin("RedWorldTxt");
         }
         else if(this.channelType == 2)
         {
            this.channelSk = UIManager.getUISkin("RedUnionTxt");
         }
         else if(this.channelType == 3)
         {
            this.channelSk = UIManager.getUISkin("RedFriendTxt");
         }
         this.channelSk.x = this.sendItemBg.x + 36;
         this.channelSk.y = this.sendItemBg.y + 5;
         addChild(this.paperSkin);
         addChild(this.channelSk);
      }
      
      private function sendPaperAgainHandler(param1:MouseEvent) : void
      {
         SendPaperItem(param1.target.parent).againSend.enabled = false;
         var _loc2_:String = MainData.getInstance().userData.redPaperOpenEndTimeStr;
         var _loc3_:String = (_loc2_.split("|") as Array)[0];
         var _loc4_:String = (_loc2_.split("|") as Array)[1];
         var _loc5_:Number = Number(StringToDate.praseTimeStrToNum(_loc3_));
         var _loc6_:Number = Number(StringToDate.praseTimeStrToNum(_loc4_));
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_SENDREDPAPER_AGAIN,this.paperUid);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("redPaper.17"),
            "textFormat":TextFormatLib.red_12px
         });
      }
   }
}

