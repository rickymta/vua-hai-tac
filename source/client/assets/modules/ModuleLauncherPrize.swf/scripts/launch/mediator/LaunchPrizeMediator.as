package launch.mediator
{
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import launch.view.LaunchPrizeWindow;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class LaunchPrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "LaunchPrizeMediator";
      
      private var _launchPrizeWindow:LaunchPrizeWindow;
      
      public function LaunchPrizeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._launchPrizeWindow = param1 as LaunchPrizeWindow;
         this._launchPrizeWindow.showHander = this.showHandler;
         this._launchPrizeWindow.getPrizeBtn.addEventListener(MouseEvent.CLICK,this.onClickGetPrizeBtn);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = int(Environment.loadingParams.opclient);
         _loc1_ = Boolean(_loc2_);
         this._launchPrizeWindow.setBtnStatus(_loc1_);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData];
      }
      
      private function onClickGetPrizeBtn(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc2_ < LaunchPrizeWindow.ITEM_NUM)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.red_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LAUNCH_PRIZE,this.onGetPrizeBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LAUNCH_PRIZE,new SocketCallback(NetConst.RE_LAUNCH_PRIZE));
      }
      
      private function onGetPrizeBack(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:Item = null;
         var _loc7_:uint = 0;
         var _loc8_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LAUNCH_PRIZE,this.onGetPrizeBack);
         var _loc2_:Object = param1.data;
         if(_loc2_.ret == "ok")
         {
            _loc3_ = Globalization.getString("copyPrize.3") + "\n";
            _loc4_ = _loc2_.grid;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               _loc7_ = uint(ItemQualityInfo.getQualityColor(_loc6_.quality));
               _loc8_ = MessageReceive.parseColor(_loc7_);
               _loc3_ += "[<font color=\'" + _loc8_ + "\'>" + _loc6_.name + "</font>]\n";
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc6_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this._launchPrizeWindow.close();
            MainData.getInstance().userData.opclient_reward = 1;
            sendNotification(NoticeConst.GET_CLIENT_PRIZE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copyPrize.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

