package valentinesday2014module.mvc.model
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import valentinesday2014module.mvc.model.vo.DataVO;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var node:XML = null;
         var idnum:Array = null;
         var IItem:IBasicInterface = null;
         node = XmlManager.chrismasWelfare.children().(@type == 5)[0];
         this._dataVO.eventsTime = String(node.@timeinfo);
         idnum = String(node.@item).split("|");
         this._dataVO.expendGoodID = idnum[0];
         IItem = ItemManager.getInstance().getItemTemplate(String(this._dataVO.expendGoodID));
         this._dataVO.expendGoodName = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(IItem.quality)) + "\'>" + IItem.name + "</font>";
         this._dataVO.expendGoodNumNow = MainData.getInstance().bagData.getNumItemByItemTemplate(this._dataVO.expendGoodID);
         this._dataVO.expendGoodNumNeed = idnum[1];
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      public function expend() : String
      {
         var _loc1_:String = this._dataVO.expendGoodName;
         var _loc2_:int = this._dataVO.expendGoodNumNow;
         var _loc3_:int = this._dataVO.expendGoodNumNeed;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ < _loc3_)
         {
            return _loc1_ + ": <font color=\'#FF0000\'>" + _loc2_ + "</font>/" + _loc3_;
         }
         return _loc1_ + ": " + _loc2_ + "/" + _loc3_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

