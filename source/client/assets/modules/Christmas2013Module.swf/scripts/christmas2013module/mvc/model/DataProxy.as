package christmas2013module.mvc.model
{
   import christmas2013module.mvc.model.vo.DataVO;
   import christmas2013module.mvc.view.utils.GL;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "christmas2013module.mvc.model.DataProxy";
      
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
         var _loc2_:XML = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         var _loc11_:IBasicInterface = null;
         var _loc12_:Boolean = false;
         var _loc1_:XMLList = XmlManager.chrismasWelfare.children();
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         this._dataVO.eventsName = [];
         this._dataVO.eventsTime = new Vector.<String>();
         this._dataVO.eventsInfo = new Vector.<String>();
         this._dataVO.eventsType = new Vector.<int>();
         this._dataVO.expendGoodName = new Vector.<String>();
         this._dataVO.nowGoodNum = new Vector.<int>();
         this._dataVO.needGoodNum = new Vector.<int>();
         this._dataVO.expendID = new Vector.<int>();
         _loc6_ = int(_loc1_.length() - 1);
         while(_loc6_ > -1)
         {
            _loc2_ = _loc1_[_loc6_];
            _loc3_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@opentime)));
            _loc4_ = Number(ModelUtilities.timeStringToNumber(String(_loc2_.@endtime)));
            _loc12_ = int(_loc2_.@type) == 1 || int(_loc2_.@type) == 2;
            if(_loc5_ > _loc3_ && _loc5_ < _loc4_ && _loc12_)
            {
               this._dataVO.eventsName.unshift(String(_loc2_.@name));
               this._dataVO.eventsTime.unshift(String(_loc2_.@timeinfo));
               this._dataVO.eventsInfo.unshift("※" + String(_loc2_.@description).replace(/\\n/g,"\n"));
               this._dataVO.eventsType.unshift(int(_loc2_.@type));
               if(String(_loc2_.@item) != "")
               {
                  _loc9_ = String(_loc2_.@item).split(",");
                  _loc7_ = 0;
                  while(_loc7_ < 2)
                  {
                     _loc10_ = String(_loc9_[_loc7_]).split("|");
                     this._dataVO.expendID[_loc7_] = _loc8_ = int(_loc10_[0]);
                     _loc11_ = ItemManager.getInstance().getItemTemplate(String(_loc8_));
                     this._dataVO.expendGoodName[_loc7_] = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc11_.quality)) + "\'>" + _loc11_.name + "</font>";
                     this._dataVO.nowGoodNum[_loc7_] = MainData.getInstance().bagData.getNumItemByItemTemplate(_loc8_);
                     this._dataVO.needGoodNum[_loc7_] = _loc10_[1];
                     _loc7_++;
                  }
               }
               if(String(_loc2_.@words) != "")
               {
                  this._dataVO.greetings = Vector.<String>(String(_loc2_.@words).split("|"));
                  this._dataVO.greetings.fixed = true;
               }
            }
            _loc6_--;
         }
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY);
      }
      
      public function expend(param1:int) : String
      {
         var _loc2_:String = this._dataVO.expendGoodName[param1];
         var _loc3_:int = this._dataVO.nowGoodNum[param1];
         var _loc4_:int = this._dataVO.needGoodNum[param1];
         if(_loc3_ < _loc4_)
         {
            return "<font color=\'#FFB932\'>" + GL.USE + _loc2_ + ":</font> <font color=\'#FF0000\'>" + _loc3_ + "</font>/" + _loc4_;
         }
         return "<font color=\'#FFB932\'>" + GL.USE + _loc2_ + ":</font> " + _loc3_ + "/" + _loc4_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

