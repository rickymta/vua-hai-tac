package game.data.titleList
{
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.BindableData;
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.NetConst;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import util.time.TimeManager;
   
   public class TitleListData extends BindableData
   {
      
      private var _addValue:Dictionary;
      
      private var _titles:Dictionary;
      
      private var hasTimeLimit:Array;
      
      private var timer:Timer;
      
      public function TitleListData()
      {
         super();
         this._addValue = new Dictionary();
         this._titles = new Dictionary();
         this.hasTimeLimit = [];
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimerHandler);
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
         if(this.hasTimeLimit[0].endTime < TimeManager.getInstance().getTime())
         {
            this.removeTitle(this.hasTimeLimit.shift().title_id);
            if(this.hasTimeLimit.length == 0)
            {
               this.timer.stop();
            }
         }
      }
      
      public function changeTitle(param1:int, param2:int) : void
      {
         var _loc3_:Object = this._titles[param1];
         _loc3_.title_id = param2;
         delete this._titles[param1];
         this._titles[param2] = _loc3_;
      }
      
      public function removeTitle(param1:int) : void
      {
         var _loc2_:TitleData = null;
         delete this._titles[param1];
         if(param1 == MainData.getInstance().userData.title)
         {
            MainData.getInstance().userData.title = 0;
            GlobalDataManager.instance.heroInfo.titleId = 0;
            this.deleteTitle(param1);
         }
         else
         {
            _loc2_ = TitleManager.getInstance().getTitleNameByID(param1);
            if(_loc2_)
            {
               this.deleteProperties(_loc2_.unEquipPropertiesAddValues,_loc2_);
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.SC_TITLEINFO_FRESH);
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:TitleData = null;
         var _loc4_:Number = NaN;
         super.parseProtoData(param1);
         for(_loc2_ in $protoData)
         {
            this._titles[$protoData[_loc2_].title_id] = $protoData[_loc2_];
            _loc3_ = TitleManager.getInstance().getTitleNameByID($protoData[_loc2_].title_id);
            if($protoData[_loc2_].title_id == MainData.getInstance().userData.title)
            {
               this.addProperties(_loc3_.propertiesAddValues,_loc3_);
            }
            else
            {
               this.addProperties(_loc3_.unEquipPropertiesAddValues,_loc3_);
            }
            if(_loc3_.titleTime != "")
            {
               _loc4_ = (int(_loc3_.titleTime) + $protoData[_loc2_].get_time) * 1000;
               this.hasTimeLimit.push({
                  "title_id":$protoData[_loc2_].title_id,
                  "endTime":_loc4_
               });
            }
         }
         this.hasTimeLimit.sortOn("endTime",Array.NUMERIC);
         if(this.hasTimeLimit.length)
         {
            this.timer.start();
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_TITLE_LIST;
      }
      
      public function isEquipTitle(param1:int) : Boolean
      {
         return Boolean(this._titles[param1].is_show == 1);
      }
      
      public function addNewTitle(param1:Object) : void
      {
         var _loc4_:Number = NaN;
         this._titles[param1.title_id] = param1;
         var _loc2_:TitleData = TitleManager.getInstance().getTitleNameByID(param1.title_id);
         if(_loc2_.titleTime != "")
         {
            _loc4_ = (int(_loc2_.titleTime) + param1.get_time) * 1000;
            this.hasTimeLimit.push({
               "title_id":param1.title_id,
               "endTime":_loc4_
            });
            this.hasTimeLimit.sortOn("endTime",Array.NUMERIC);
            if(!this.timer.running)
            {
               this.timer.start();
            }
         }
         var _loc3_:Array = _loc2_.unEquipPropertiesAddValues;
         this.addProperties(_loc3_,_loc2_);
      }
      
      public function setTitle(param1:int, param2:int) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc3_:TitleData = TitleManager.getInstance().getTitleNameByID(param1);
         if(_loc3_)
         {
            _loc4_ = _loc3_.unEquipPropertiesAddValues;
            _loc5_ = _loc3_.propertiesAddValues;
            this.deleteProperties(_loc5_,_loc3_);
            this.addProperties(_loc4_,_loc3_);
            this._titles[param1].is_show = 0;
         }
         _loc3_ = TitleManager.getInstance().getTitleNameByID(param2);
         if(_loc3_)
         {
            _loc4_ = _loc3_.unEquipPropertiesAddValues;
            _loc5_ = _loc3_.propertiesAddValues;
            this.addProperties(_loc5_,_loc3_);
            this.deleteProperties(_loc4_,_loc3_);
            this._titles[param2].is_show = 1;
         }
      }
      
      public function deleteTitle(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:TitleData = TitleManager.getInstance().getTitleNameByID(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.unEquipPropertiesAddValues;
            _loc4_ = _loc2_.propertiesAddValues;
            this.deleteProperties(_loc4_,_loc2_);
            this.addProperties(_loc3_,_loc2_);
            this._titles[param1].is_show = 0;
         }
      }
      
      public function hasTitle(param1:int) : Boolean
      {
         return this._titles[param1];
      }
      
      private function addProperties(param1:Array, param2:TitleData) : void
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = int(param1[_loc5_].property);
            if(!this._addValue[_loc4_])
            {
               this._addValue[_loc4_] = 0;
            }
            this._addValue[_loc4_] += int(param1[_loc5_].value);
            _loc5_++;
         }
      }
      
      private function deleteProperties(param1:Array, param2:TitleData) : void
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = int(param1[_loc5_].property);
            this._addValue[_loc4_] -= int(param1[_loc5_].value);
            _loc5_++;
         }
      }
      
      public function getTitleList() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in this._titles)
         {
            _loc1_.push(this._titles[_loc2_]);
         }
         return _loc1_;
      }
      
      public function getAddValueByPropertyID(param1:int) : Number
      {
         return this._addValue[param1] ? Number(this._addValue[param1]) : 0;
      }
      
      public function getAllAddValue() : Dictionary
      {
         return this._addValue;
      }
      
      public function freshTitleInfoAddValue() : void
      {
      }
   }
}

