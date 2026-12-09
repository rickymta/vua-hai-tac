package game.modules.mainUI.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.mainUI.view.ValuabelBookModule;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ValuableBookMediator extends PirateMediator
   {
      
      public static const NAME:String = "ValuableBookMediator";
      
      private var _valuableBook:ValuabelBookModule;
      
      public function ValuableBookMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._valuableBook = param1 as ValuabelBookModule;
         this._valuableBook.bookContainer.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._valuableBook.showHandler = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:Array = MainData.getInstance().openSwitchData.allOpenStep;
         var _loc2_:Array = ValuableBookManager.getNextNodeTips(_loc1_);
         this._valuableBook.setDescText(_loc2_[0],_loc2_[1]);
         if(ValuableBookManager.isOpenAll(_loc1_))
         {
            this.hideHandler();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().openSwitchData];
      }
      
      private function hideHandler() : void
      {
         this._valuableBook.visible = false;
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         this._valuableBook.removeBtnLight();
         if(PopUpCenter.containsWin(ModuleName.MODULE_VALUABLE_BOOK))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_VALUABLE_BOOK,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_VALUABLE_BOOK,ModuleParams.act_Open));
         }
      }
      
      private function openNewNodeEffect(param1:int) : void
      {
         var _loc2_:Array = null;
         if(ValuableBookManager.isInNodeIds(param1))
         {
            _loc2_ = ValuableBookManager.getNextNodeTips(MainData.getInstance().openSwitchData.allOpenStep);
            this._valuableBook.setDescText(_loc2_[0],_loc2_[1]);
            if(ValuableBookManager.isLastNode(param1))
            {
               this._valuableBook.visible = false;
            }
            else if(this._valuableBook.visible)
            {
               this._valuableBook.addBtnLight();
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.OPEN_NEWSTEP:
               this.openNewNodeEffect(int(param1.getBody()));
               _loc2_ = int(param1.getBody());
               switch(_loc2_)
               {
                  case 37:
                     MainData.getInstance().exitTipsData.boatCount = 10;
                     break;
                  case 36:
                     MainData.getInstance().exitTipsData.cookCount = 10;
                     break;
                  case 31:
                     MainData.getInstance().exitTipsData.orderCount = 10;
                     break;
                  case 21:
                     MainData.getInstance().exitTipsData.eliteCount = 5;
                     break;
                  case 19:
                     MainData.getInstance().exitTipsData.arenaCount = 20;
                     break;
                  case 13:
                     MainData.getInstance().exitTipsData.talkCount = 5;
                     break;
                  case 27:
                     MainData.getInstance().exitTipsData.treasureCount = 5;
                     break;
                  case 26:
                     MainData.getInstance().exitTipsData.smeltCount = 50;
                     break;
                  case 42:
                     _loc3_ = Math.floor((MainData.getInstance().groupData.roleModle.level - 70) / 5) + 5;
                     _loc3_ = _loc3_ > 12 ? 12 : _loc3_;
                     MainData.getInstance().exitTipsData.soulCount = _loc3_ + 5;
                     break;
                  case 49:
                     MainData.getInstance().exitTipsData.gemmaxtixCount = 10;
                     break;
                  case 44:
                     _loc4_ = 2;
                     if(4 < MainData.getInstance().userData.vip <= 8)
                     {
                        _loc4_ = 3;
                     }
                     else if(MainData.getInstance().userData.vip > 8)
                     {
                        _loc4_ = 4;
                     }
                     else
                     {
                        _loc4_ = 2;
                     }
                     MainData.getInstance().exitTipsData.impelCount = _loc4_;
                     break;
                  case 41:
                     MainData.getInstance().exitTipsData.allBlueCount = 25;
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this._valuableBook.resizeStage();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.OPEN_NEWSTEP];
      }
   }
}

