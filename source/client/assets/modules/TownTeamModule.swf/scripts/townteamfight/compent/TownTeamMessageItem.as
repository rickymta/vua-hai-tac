package townteamfight.compent
{
   import flash.events.TextEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   
   public class TownTeamMessageItem extends ItemRender
   {
      
      private var txt:Label;
      
      public function TownTeamMessageItem()
      {
         super();
         this.txt = addChild(new Label("")) as Label;
         this.txt.addEventListener(TextEvent.LINK,this.onLink);
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.text));
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         this.txt.htmlText = param1.text;
         if(param1.type != 1)
         {
            this.mouseChildren = false;
            this.mouseEnabled = false;
         }
      }
   }
}

