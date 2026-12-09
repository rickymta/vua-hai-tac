package game.modules.pirateArena.view
{
   import flash.events.TextEvent;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.RankInFo;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class FightingRankItem extends UISprite
   {
      
      public var rankInFo:RankInFo;
      
      private var numTxt:Label;
      
      private var nameTxt:Label;
      
      private var integralTxt:Label;
      
      private var fightingTxt:Label;
      
      public function FightingRankItem(param1:RankInFo)
      {
         super();
         this.rankInFo = param1;
         this.numTxt = new Label();
         this.numTxt.x = 10;
         this.numTxt.y = 10;
         this.addChild(this.numTxt);
         this.nameTxt = new Label();
         this.nameTxt.x = 30;
         this.nameTxt.y = this.numTxt.y;
         this.addChild(this.nameTxt);
         this.integralTxt = new Label();
         this.integralTxt.x = this.nameTxt.x + 95;
         this.integralTxt.y = this.numTxt.y;
         this.addChild(this.integralTxt);
         if(this.rankInFo.rankNum == 1)
         {
            this.numTxt.defaultTextFormat = TextFormatLib.format_0xFF0000_12px_s;
            this.nameTxt.defaultTextFormat = TextFormatLib.format_0xFF0000_12px_s;
            this.integralTxt.defaultTextFormat = TextFormatLib.format_0xFF0000_12px_s;
         }
         else if(this.rankInFo.rankNum == 2)
         {
            this.numTxt.defaultTextFormat = TextFormatLib.format_0x0066FF_12px_s;
            this.nameTxt.defaultTextFormat = TextFormatLib.format_0x0066FF_12px_s;
            this.integralTxt.defaultTextFormat = TextFormatLib.format_0x0066FF_12px_s;
         }
         else if(this.rankInFo.rankNum == 3)
         {
            this.numTxt.defaultTextFormat = TextFormatLib.format_0xffc000_12px;
            this.nameTxt.defaultTextFormat = TextFormatLib.format_0xffc000_12px;
            this.integralTxt.defaultTextFormat = TextFormatLib.format_0xffc000_12px;
         }
         else
         {
            this.numTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
            this.nameTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
            this.integralTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
         }
         this.numTxt.text = param1.rankNum + ".";
         this.nameTxt.text = param1.rankName.toString();
         if(param1.isIntegral)
         {
            this.integralTxt.text = param1.rankIntegral + Globalization.getString("Gl.70");
         }
         else
         {
            this.integralTxt.text = param1.rankSuccessNum + Globalization.getString("arenas.22");
         }
         if(PirateArenaManager.instance.pirateArenaUid != this.rankInFo.id)
         {
            this.fightingTxt = new Label("",TextFormatLib.format_0xFF0000_12px_s);
            this.fightingTxt.htmlText = HTMLForTextField.getHerfTag(Globalization.getString("arenas.3"),"event:playRecord");
            this.fightingTxt.addEventListener(TextEvent.LINK,this.onClick);
            this.fightingTxt.x = this.integralTxt.x + 72;
            this.fightingTxt.y = this.numTxt.y;
            this.addChild(this.fightingTxt);
         }
         this.setToolTip(param1.serverName,UISprite.CENTER_MIDDLE);
      }
      
      private function onClick(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ATTACK_RANK_PLAYER,this.rankInFo.id);
      }
      
      public function setAttactLink(param1:Boolean) : void
      {
         if(this.fightingTxt)
         {
            this.fightingTxt.visible = param1;
         }
      }
   }
}

