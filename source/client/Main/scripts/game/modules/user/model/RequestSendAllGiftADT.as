package game.modules.user.model
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_GoodWill;
   
   public class RequestSendAllGiftADT
   {
      
      private var _allItem:Array;
      
      private var _giftBaseAddValue:uint;
      
      private var _to:uint;
      
      private var _likeType:uint;
      
      private var _likeItemPercent:uint;
      
      public var goodLevel:uint;
      
      public var gold:uint;
      
      public var fineAddValue:uint;
      
      private var _totalNum:uint;
      
      public var allGiftGID:Array = [];
      
      public var goldPercent:uint;
      
      private var _likeItem:Array = [];
      
      private var _likeItemTotalNum:uint;
      
      public var justSendLikeItem:Boolean;
      
      public function RequestSendAllGiftADT()
      {
         super();
      }
      
      public function getSendGiftList() : Vector.<RequestSendGiftADT>
      {
         var _loc5_:uint = 0;
         var _loc7_:RequestSendGiftADT = null;
         var _loc1_:Vector.<RequestSendGiftADT> = new Vector.<RequestSendGiftADT>();
         var _loc2_:int = int(this._allItem.length);
         var _loc3_:uint = this.gold / this._totalNum;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!this.justSendLikeItem)
         {
            while(_loc4_ < _loc2_)
            {
               _loc5_ = _loc3_ * this._allItem[_loc4_].item_num;
               _loc6_ = MainData.getInstance().bagData.userBag.getItemGid(this._allItem[_loc4_]);
               _loc7_ = new RequestSendGiftADT();
               _loc7_.continueSend = true;
               _loc7_.gid = _loc6_;
               _loc7_.gold = _loc5_;
               _loc7_.hid = this._to;
               _loc7_.goodLevel = this.goodLevel;
               _loc7_.goodWillValue = this.getItemAddValue(this._allItem[_loc4_],this.goldPercent);
               _loc7_.item = this._allItem[_loc4_];
               _loc7_.itemid = (this._allItem[_loc4_] as game.items.framework.items.Item).item_id;
               _loc7_.itemNum = (this._allItem[_loc4_] as game.items.framework.items.Item).item_num;
               _loc1_.push(_loc7_);
               _loc4_++;
            }
         }
         else
         {
            _loc2_ = int(this._likeItem.length);
            while(_loc4_ < _loc2_)
            {
               _loc5_ = _loc3_ * this._likeItem[_loc4_].item_num;
               _loc6_ = MainData.getInstance().bagData.userBag.getItemGid(this._likeItem[_loc4_]);
               _loc7_ = new RequestSendGiftADT();
               _loc7_.continueSend = true;
               _loc7_.gid = _loc6_;
               _loc7_.gold = _loc5_;
               _loc7_.hid = this._to;
               _loc7_.goodLevel = this.goodLevel;
               _loc7_.goodWillValue = this.getItemAddValue(this._likeItem[_loc4_],this.goldPercent);
               _loc7_.item = this._likeItem[_loc4_];
               _loc7_.itemid = (this._likeItem[_loc4_] as game.items.framework.items.Item).item_id;
               _loc7_.itemNum = (this._likeItem[_loc4_] as game.items.framework.items.Item).item_num;
               _loc1_.push(_loc7_);
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      private function getItemAddValue(param1:game.items.framework.items.Item, param2:uint = 0) : uint
      {
         var _loc3_:int = (param1.template as Template_GoodWill).gift_type;
         var _loc4_:int = (param1.template as Template_GoodWill).haogan_baseValue;
         var _loc5_:Number = 0;
         if(this._likeType == _loc3_)
         {
            _loc5_ = this._likeItemPercent;
         }
         return Math.floor(_loc4_ * (1 + param2 / 10000) * (1 + _loc5_ / 10000) * param1.item_num);
      }
      
      public function get likeItemNum() : uint
      {
         return this._likeItemTotalNum;
      }
      
      public function get likeItem() : Array
      {
         return this._likeItem;
      }
      
      public function get allItem() : Array
      {
         return this._allItem;
      }
      
      public function get sendGiftNum() : uint
      {
         if(this.justSendLikeItem)
         {
            return this._likeItem.length;
         }
         return this._allItem.length;
      }
      
      public function set allItem(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this._allItem = param1;
         var _loc2_:int = int(this._allItem.length);
         this._totalNum = 0;
         this._likeItemTotalNum = 0;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._allItem[_loc3_])
            {
               this._totalNum += this._allItem[_loc3_].item_num;
               _loc4_ = MainData.getInstance().bagData.userBag.getItemGid(this._allItem[_loc3_]);
               if(_loc4_ >= 0)
               {
                  this.allGiftGID.push(_loc4_);
               }
               _loc5_ = (this._allItem[_loc3_].template as Template_GoodWill).gift_type;
               if(this._likeType == _loc5_)
               {
                  this._likeItem.push(this._allItem[_loc3_]);
                  this._likeItemTotalNum += this._allItem[_loc3_].item_num;
               }
            }
            _loc3_++;
         }
      }
      
      public function get giftBaseAddValue() : uint
      {
         return this._giftBaseAddValue;
      }
      
      public function get to() : uint
      {
         return this._to;
      }
      
      public function set to(param1:uint) : void
      {
         this._to = param1;
      }
      
      public function set giftBaseAddValue(param1:uint) : void
      {
         this._giftBaseAddValue = param1;
      }
      
      public function refreshPreciouseBaseAddValue() : Number
      {
         var _loc1_:int = int(this._allItem.length);
         var _loc2_:Number = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this.justSendLikeItem)
         {
            _loc1_ = int(this._likeItem.length);
            while(_loc3_ < _loc1_)
            {
               _loc4_ = (this._likeItem[_loc3_].template as Template_GoodWill).gift_type;
               _loc5_ = (this._likeItem[_loc3_].template as Template_GoodWill).haogan_baseValue;
               _loc2_ += Math.floor(_loc5_ * this._likeItem[_loc3_].item_num);
               _loc3_++;
            }
            this._giftBaseAddValue = _loc2_;
         }
         else
         {
            while(_loc3_ < _loc1_)
            {
               _loc4_ = (this._allItem[_loc3_].template as Template_GoodWill).gift_type;
               _loc5_ = (this._allItem[_loc3_].template as Template_GoodWill).haogan_baseValue;
               _loc2_ += Math.floor(_loc5_ * this._allItem[_loc3_].item_num);
               _loc3_++;
            }
            this._giftBaseAddValue = _loc2_;
         }
         return _loc2_;
      }
      
      public function getPreciouseFinalAddValue(param1:uint) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = 0;
         var _loc4_:int = 0;
         if(!this.justSendLikeItem)
         {
            _loc2_ = int(this._allItem.length);
            while(_loc4_ < _loc2_)
            {
               _loc3_ += this.getItemAddValue(this._allItem[_loc4_],param1);
               _loc4_++;
            }
         }
         else
         {
            _loc2_ = int(this._likeItem.length);
            while(_loc4_ < _loc2_)
            {
               _loc3_ += this.getItemAddValue(this._likeItem[_loc4_],param1);
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public function get likeItemPercent() : uint
      {
         return this._likeItemPercent;
      }
      
      public function set likeItemPercent(param1:uint) : void
      {
         this._likeItemPercent = param1;
      }
      
      public function get totalNum() : uint
      {
         return this._totalNum;
      }
      
      public function get likeType() : uint
      {
         return this._likeType;
      }
      
      public function set likeType(param1:uint) : void
      {
         this._likeType = param1;
      }
   }
}

