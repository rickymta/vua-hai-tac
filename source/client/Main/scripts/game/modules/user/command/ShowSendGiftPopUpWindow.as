package game.modules.user.command
{
   import game.modules.user.model.RequestSendGiftADT;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.HeroPreciouseAskWindow;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public final class ShowSendGiftPopUpWindow extends SimpleCommand
   {
      
      public function ShowSendGiftPopUpWindow()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestSendGiftADT = param1.getBody() as RequestSendGiftADT;
         if(_loc2_)
         {
            PopUpCenter.addPopUp(HeroPreciouseAskWindow.NAME,new HeroPreciouseAskWindow(),true,true,_loc2_);
         }
      }
   }
}

