package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.model.vo.ReportVO;
   import flash.events.TextEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class WarRepalyItem extends UISprite
   {
      
      public var contentTxt:Label;
      
      public var replayId:int;
      
      public var lookRelay:Label;
      
      public function WarRepalyItem()
      {
         super();
         this.contentTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.contentTxt.x = 20;
         this.addChild(this.contentTxt);
         this.lookRelay = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.lookRelay.x = 195;
         this.lookRelay.htmlText = "<a href=\'event:replay\'><b>" + Globalization.getString("AttackTeamGroupUpMoudle.46") + "</b></a>";
         this.lookRelay.addEventListener(TextEvent.LINK,this.onLink);
         this.addChild(this.lookRelay);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,this.replayId);
      }
      
      public function setItemData(param1:ReportVO) : void
      {
         if(Boolean(param1.win.viewName) && Boolean(param1.lose.viewName))
         {
            this.replayId = param1.id;
            this.contentTxt.text = StringUtil.substitute(Globalization.getString("AttackTeamGroupUpMoudle.47"),param1.win.viewName,param1.lose.viewName);
         }
      }
   }
}

