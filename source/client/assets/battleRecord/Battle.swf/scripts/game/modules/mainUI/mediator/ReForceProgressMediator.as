package game.modules.mainUI.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.strengthen.StrengthenData;
   import game.modules.mainUI.view.StrengthenBarModule;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ReForceProgressMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.mainUI.mediator.ReForceProgressMediator";
      
      public function ReForceProgressMediator(param1:Object = null)
      {
         super(NAME,param1);
         StrengthenBarModule(param1).showHandler = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         MainData.getInstance().strengthenData.bindSetter("reinforce_probability",this.refreshStrengthenState);
         MainData.getInstance().strengthenData.bindSetter("is_max_probability",this.refreshStrengthenState);
         this.refreshStrengthenState(null);
      }
      
      private function refreshStrengthenState(param1:Object) : void
      {
         var _loc2_:StrengthenData = MainData.getInstance().strengthenData;
         var _loc3_:int = MainData.getInstance().userData.vip;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step11))
         {
            Label(viewComponent.rate_txt).text = _loc2_.reinforce_probability + "%";
            ProgressBar(viewComponent.proBar).updateProgressByVal(_loc2_.reinforce_probability,100);
            if(_loc2_.is_max_probability)
            {
               Label(viewComponent.rate_txt).textColor = ColorLib.green;
               Label(viewComponent.rate_txt).text = 100 + "%";
               ProgressBar(viewComponent.proBar).updateProgressByVal(100,100);
            }
            else if(_loc2_.reinforce_direction)
            {
               Label(viewComponent.rate_txt).textColor = ColorLib.green;
            }
            else
            {
               Label(viewComponent.rate_txt).textColor = ColorLib.red;
            }
         }
         else
         {
            ProgressBar(viewComponent.proBar).updateProgressByVal(100,100);
            Label(viewComponent.rate_txt).text = 100 + "%";
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().strengthenData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               viewComponent.x = Core.stgW - 149;
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step11):
               this.refreshStrengthenState(null);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step11)];
      }
   }
}

