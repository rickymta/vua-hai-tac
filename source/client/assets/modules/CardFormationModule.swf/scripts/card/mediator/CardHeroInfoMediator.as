package card.mediator
{
   import card.view.CardHeroInfo;
   import com.greensock.TweenLite;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CardHeroInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "card.mediator.CardHeroInfoMediator";
      
      public function CardHeroInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         CardHeroInfo(param1).btn_open.addEventListener(MouseEvent.CLICK,this.tweenShowPanel);
         CardHeroInfo(param1).btn_close.addEventListener(MouseEvent.CLICK,this.tweenHidePanel);
      }
      
      private function showHandler(param1:Object) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(CardHeroInfo(viewComponent).btn_close.visible)
               {
                  CardHeroInfo(viewComponent).x = Core.stgW - 268;
               }
               else
               {
                  CardHeroInfo(viewComponent).x = Core.stgW;
               }
         }
      }
      
      private function tweenHidePanel(param1:MouseEvent) : void
      {
         CardHeroInfo(viewComponent).btn_open.visible = true;
         CardHeroInfo(viewComponent).btn_close.visible = false;
         TweenLite.to(CardHeroInfo(viewComponent),0.3,{"x":Core.stgW});
      }
      
      private function tweenShowPanel(param1:MouseEvent) : void
      {
         CardHeroInfo(viewComponent).btn_open.visible = false;
         CardHeroInfo(viewComponent).btn_close.visible = true;
         TweenLite.to(CardHeroInfo(viewComponent),0.3,{"x":Core.stgW - 268});
      }
   }
}

