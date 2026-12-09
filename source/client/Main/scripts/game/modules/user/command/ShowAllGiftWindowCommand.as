package game.modules.user.command
{
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious.SendAllGiftAskWindow;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowAllGiftWindowCommand extends SimpleCommand
   {
      
      public function ShowAllGiftWindowCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(PopUpCenter.containsWin(SendAllGiftAskWindow.NAME))
         {
            PopUpCenter.removePopUp(SendAllGiftAskWindow.NAME);
         }
         PopUpCenter.addPopUp(SendAllGiftAskWindow.NAME,new SendAllGiftAskWindow(),true,true,param1.getBody());
      }
   }
}

