package valuableBook.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.mainUI.view.ValuabelBookModule;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import valuableBook.bookManager.BookManager;
   import valuableBook.command.BookCommand;
   import valuableBook.proxy.BookProxy;
   import valuableBook.view.BookWindow;
   
   public class BookMediator extends PirateMediator
   {
      
      public static const NAME:String = "BookMediator";
      
      private var _bookWindow:BookWindow;
      
      public function BookMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._bookWindow = param1 as BookWindow;
         this._bookWindow.showHander = this.showHandler;
         this._bookWindow.getPrizeCallBack = this.getPrize;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkComplete);
      }
      
      private function checkComplete() : void
      {
         sendNotification(NoticeConst.CS_GET_BOOK_PRIZE_INFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().openSwitchData];
      }
      
      private function setNodeList() : void
      {
         var _loc1_:Array = MainData.getInstance().openSwitchData.allOpenStep;
         var _loc2_:Array = BookManager.getOpenNodeInfo(_loc1_);
         this._bookWindow.setBookListData(_loc2_);
         var _loc3_:ValuabelBookModule = ModuleManager.instance.getContent(ModuleName.module_ValuableBook) as ValuabelBookModule;
         this._bookWindow.initCheckBoxStatus(_loc3_.visible);
      }
      
      private function getPrize(param1:int, param2:Boolean, param3:Boolean) : void
      {
         if(!param3)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.1"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(!param2)
         {
            sendNotification(NoticeConst.CS_GET_BOOK_PRIZE,param1);
            return;
         }
         var _loc4_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc4_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_BOOK_PRIZE,param1);
      }
      
      private function updateIsGetPrize() : void
      {
         var _loc1_:BookProxy = facade.retrieveProxy(BookProxy.NAME) as BookProxy;
         this._bookWindow.setIsGetPrize(_loc1_.openNodeRewardInfo);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new BookProxy());
         facade.registerCommand(NoticeConst.CS_GET_BOOK_PRIZE_INFO,BookCommand);
         facade.registerCommand(NoticeConst.CS_GET_BOOK_PRIZE,BookCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(BookProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_BOOK_PRIZE_INFO);
         facade.removeCommand(NoticeConst.CS_GET_BOOK_PRIZE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_BOOK_PRIZE_INFO:
               this.setNodeList();
               this.updateIsGetPrize();
               break;
            case NoticeConst.SC_GET_BOOK_PRIZE:
               this._bookWindow.bookListUI.updateSelectState();
               this.updateIsGetPrize();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_BOOK_PRIZE_INFO,NoticeConst.SC_GET_BOOK_PRIZE];
      }
   }
}

