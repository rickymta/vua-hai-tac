package petRoomModule.view
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import petRoomModule.event.MyEvent;
   import petRoomModule.view.ui.PetGroupBtn;
   import util.Globalization;
   
   public class CopetListGroup extends UISprite
   {
      
      public static const EVENT_CHANGE_VALUE:String = "EVENT_CHANGE_VALUE";
      
      private var copetListBg:UISkin;
      
      private var copetListTitle:Label;
      
      private var copetListContainer:UISprite;
      
      private var pageBtn:PageNavigator;
      
      public var copetListInfoArr:Array = [];
      
      public var hasCopetsArr:Array = [];
      
      private var cardListUIArr:Array = [];
      
      private var curPage:int = 1;
      
      public var ownCardNum:int;
      
      private var cardIdArr:Array = [];
      
      public var cardMaxNum:int;
      
      private var changeClickArr:Array = [];
      
      public var firstOwnNum:int;
      
      private var setectType:String;
      
      private var curClickCardId:int;
      
      public function CopetListGroup()
      {
         super();
         this.copetListBg = UIManager.getUISkin("pane_bg");
         this.copetListBg.width = 145;
         this.copetListBg.height = 440;
         addChild(this.copetListBg);
         this.copetListTitle = new Label(Globalization.getString("copetRoom.2"),TextFormatLib.format_0xebce82_12px,null,true);
         this.copetListTitle.y = 2;
         this.copetListTitle.autoSize = "center";
         this.copetListTitle.width = 145;
         this.addChild(this.copetListTitle);
         this.copetListContainer = new UISprite();
         this.copetListContainer.x = 16;
         this.copetListContainer.y = 35;
         addChild(this.copetListContainer);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 20;
         this.pageBtn.y = 405;
         addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.initPetListArr();
      }
      
      private function initPetListArr() : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:Object = null;
         var _loc1_:int = int(XmlManager.copetRoomXml.petattached_illustrations.@maxType);
         var _loc2_:String = Globalization.getString("copetRoom.3");
         var _loc3_:int = 0;
         var _loc4_:Object = new Object();
         _loc4_.id = _loc3_;
         _loc4_.name = _loc2_;
         this.copetListInfoArr.push(_loc4_);
         var _loc5_:int = 0;
         while(_loc5_ < _loc1_)
         {
            _loc6_ = _loc5_ + 1;
            _loc7_ = "typeName_" + _loc6_;
            _loc8_ = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc7_);
            _loc9_ = _loc8_.split("|");
            _loc10_ = _loc9_[0];
            _loc11_ = _loc6_;
            _loc12_ = {
               "id":_loc11_,
               "name":_loc10_
            };
            this.copetListInfoArr.push(_loc12_);
            _loc5_++;
         }
         this.setCopyListNum(this.copetListInfoArr);
         this.updateListData(this.copetListInfoArr,this.hasCopetsArr);
      }
      
      public function updateListData(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:PetGroupBtn = null;
         var _loc12_:int = 0;
         while(this.copetListContainer.numChildren > 0)
         {
            this.copetListContainer.removeChildAt(0);
         }
         var _loc4_:int = int(param1.length);
         this.curPage = this.pageBtn.currentPage;
         var _loc5_:int = Math.ceil(_loc4_ / PetListGroup.MAX_LIST_NUM);
         this.pageBtn.init(this.curPage,_loc5_);
         var _loc6_:int = this.curPage < _loc5_ ? int(this.curPage * PetListGroup.MAX_LIST_NUM) : _loc4_;
         _loc3_ = (this.curPage - 1) * PetListGroup.MAX_LIST_NUM;
         while(_loc3_ < _loc6_)
         {
            this.ownCardNum = 0;
            if(param1 != null && param1.length != 0)
            {
               _loc7_ = param1[_loc3_];
               if(_loc7_.id == 0)
               {
                  _loc9_ = XmlManager.copetRoomXml.petattached_illustrations.attribute("id");
               }
               else
               {
                  _loc8_ = "typeID_" + _loc7_.id;
                  _loc9_ = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc8_);
               }
               this.cardIdArr = _loc9_.split("|");
               this.cardMaxNum = this.cardIdArr.length;
               _loc10_ = 0;
               while(_loc10_ < this.cardIdArr.length)
               {
                  if(param2.length == 0)
                  {
                     break;
                  }
                  _loc12_ = param2.indexOf(int(this.cardIdArr[_loc10_]));
                  if(_loc12_ != -1)
                  {
                     this.ownCardNum += 1;
                  }
                  _loc10_++;
               }
               _loc11_ = new PetGroupBtn("",UIManager.getMultiUISkin("button_prize"),param1[_loc3_].name);
               _loc11_.text = param1[_loc3_].name + "(" + this.ownCardNum + "/" + this.cardMaxNum + ")";
               _loc11_.offsetY = 11;
               _loc11_.normalTextFormat = _loc11_.checkTextFormat = TextFormatLib.format_0xFFED89_12px;
               _loc11_.y = int(_loc3_ % PetListGroup.MAX_LIST_NUM) * 40 - 10;
               _loc11_.cardId = _loc7_.id;
               _loc11_.x = -10;
               _loc11_.ownPetNum = this.ownCardNum;
               if(_loc7_.id == 0)
               {
                  this.firstOwnNum = int(this.ownCardNum);
               }
               _loc11_.cardName = param1[_loc3_].name;
               this.copetListContainer.addChild(_loc11_);
               _loc11_.addEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this.changeClickArr.push(_loc11_);
               if(this.setectType == param1[_loc3_].name)
               {
                  _loc11_.isCheck = true;
               }
               else
               {
                  _loc11_.isCheck = false;
               }
            }
            _loc3_++;
         }
      }
      
      private function listSelectHandler(param1:MouseEvent) : void
      {
         if(this.setectType == param1.target.cardName)
         {
            return;
         }
         var _loc2_:MyEvent = new MyEvent(EVENT_CHANGE_VALUE);
         _loc2_.obj = param1.target;
         this.dispatchEvent(_loc2_);
         this.setectType = param1.target.cardName;
         this.setSelListUI(param1.target as PetGroupBtn);
      }
      
      public function setCardCurData(param1:int) : void
      {
         this.curClickCardId = param1;
         this.setectType = this.copetListInfoArr[this.curClickCardId].name;
         this.setSelListUI(this.cardListUIArr[this.curClickCardId]);
      }
      
      private function setSelListUI(param1:PetGroupBtn) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.changeClickArr.length)
         {
            if(this.setectType == this.changeClickArr[_loc2_].cardName)
            {
               this.changeClickArr[_loc2_].isCheck = true;
            }
            else
            {
               this.changeClickArr[_loc2_].isCheck = false;
            }
            _loc2_++;
         }
      }
      
      public function setCopyListNum(param1:Array) : void
      {
         var _loc4_:PetGroupBtn = null;
         if(this.cardListUIArr.length == PetListGroup.MAX_LIST_NUM)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc3_ >= PetListGroup.MAX_LIST_NUM)
            {
               return;
            }
            _loc4_ = this.cardListUIArr[_loc3_] == null ? new PetGroupBtn("",UIManager.getMultiUISkin("button_prize")) : this.cardListUIArr[_loc3_];
            this.cardListUIArr[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this.copetListInfoArr,this.hasCopetsArr);
      }
   }
}

