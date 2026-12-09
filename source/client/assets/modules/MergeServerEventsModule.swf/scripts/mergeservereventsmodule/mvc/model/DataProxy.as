package mergeservereventsmodule.mvc.model
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import mergeservereventsmodule.mvc.model.vo.DataVO;
   import mergeservereventsmodule.mvc.view.utils.GL;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "mergeservereventsmodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME,new DataVO());
      }
      
      override public function onRegister() : void
      {
         this._dataVO = getData() as DataVO;
      }
      
      public function setNeedDataSourceNum(param1:int) : void
      {
         this._dataVO.dataSourceNeedNum = param1;
      }
      
      public function getNeedDataSourceNum() : int
      {
         return this._dataVO.dataSourceNeedNum;
      }
      
      public function getDataSourceReadyNum() : int
      {
         return this._dataVO.dataSourceReadyNum;
      }
      
      public function updateDataSourceReadyNum() : void
      {
         ++this._dataVO.dataSourceReadyNum;
         this.checkDataReady();
      }
      
      public function checkDataReady() : void
      {
         if(this.getDataSourceReadyNum() == this.getNeedDataSourceNum())
         {
            sendNotification(NoticeConst.MERGE_SERVER_EVENTS_DATA_READY);
         }
      }
      
      public function dataCommonReady() : void
      {
         this.updateDataSourceReadyNum();
      }
      
      public function setDataStartTime(param1:Array) : void
      {
         this._dataVO.dataStartTime = param1;
         this.updateDataSourceReadyNum();
      }
      
      public function getDataStartTime() : Array
      {
         return this._dataVO.dataStartTime;
      }
      
      public function setDataConfig(param1:Vector.<Vector.<String>>) : void
      {
         this._dataVO.dataConfig = param1;
         this.setDataRewardContent(param1);
         this.updateDataSourceReadyNum();
      }
      
      public function getDataConfig() : Vector.<Vector.<String>>
      {
         return this._dataVO.dataConfig;
      }
      
      public function setDataEndDate(param1:Array) : void
      {
         this._dataVO.dataEndDate = param1;
         this.setDataEvents(param1);
         this.updateDataSourceReadyNum();
      }
      
      public function getDataEndDate() : Array
      {
         return this._dataVO.dataEndDate;
      }
      
      public function setDataEvents(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.length);
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(TimeManager.getInstance().getTime() < (param1[_loc3_] as Date).getTime())
            {
               _loc4_[_loc4_.length] = _loc3_;
            }
            _loc3_++;
         }
         this._dataVO.dataEvents = _loc4_;
      }
      
      public function getDataEvents() : Array
      {
         return this._dataVO.dataEvents;
      }
      
      public function setDataRewardContent(param1:Vector.<Vector.<String>>) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:int = int(param1.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_[_loc6_] = [];
            _loc3_ = param1[_loc6_][4].split(TextStyle.CHAR_VERTICAL_BARS);
            _loc5_ = int(_loc3_.length);
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc2_[_loc6_][_loc7_] = String(_loc3_[_loc7_]).split(TextStyle.CHAR_AND);
               _loc7_++;
            }
            _loc6_++;
         }
         this._dataVO.dataRewardContent = _loc2_;
      }
      
      public function getDataRewardContent() : Array
      {
         return this._dataVO.dataRewardContent;
      }
      
      public function setDataRewardLast(param1:Array) : void
      {
         this._dataVO.dataRewardLast = param1;
         sendNotification(NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_LAST_READY);
      }
      
      public function getDataRewardLast() : Array
      {
         return this._dataVO.dataRewardLast;
      }
      
      public function setDataReward(param1:Object) : void
      {
         this._dataVO.dataReward = param1;
         var _loc2_:Array = param1.res;
         var _loc3_:int = int(_loc2_.length);
         this.updateMainData(_loc2_,_loc3_);
         var _loc4_:String = Globalization.getString(GL.TIP_START);
         var _loc5_:int;
         var _loc6_:int = _loc5_ = int(this.getDataRewardLast()[0]);
         var _loc7_:int = _loc6_ + _loc3_;
         var _loc8_:Array = this.getDataRewardContent()[0];
         while(_loc6_ < _loc7_)
         {
            _loc4_ += TextStyle.CHAR_BREAK + _loc8_[_loc6_][1];
            _loc6_++;
         }
         sendNotification(NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_READY,[_loc4_,_loc5_,_loc7_]);
         this._dataVO.dataRewardLast[0] += _loc3_;
         this._dataVO.dataRewardLast[1] = false;
      }
      
      public function getDataReward() : Object
      {
         return this._dataVO.dataReward;
      }
      
      public function updateMainData(param1:Array, param2:int) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + Number(param1[_loc3_].belly);
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1[_loc3_].execution);
            _loc3_++;
         }
      }
   }
}

