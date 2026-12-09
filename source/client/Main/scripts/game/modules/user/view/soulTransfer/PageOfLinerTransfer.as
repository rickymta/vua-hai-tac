package game.modules.user.view.soulTransfer
{
   import game.manager.UIManager;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class PageOfLinerTransfer extends UISprite
   {
      
      private var box:UIBox;
      
      private var uiList:Vector.<ListItemOfLinerTransfer>;
      
      public var transferButtonCallBack:Function;
      
      public var gotoCopyButton:Function;
      
      public var indexer:PageIndexerOfLinerTransfer;
      
      private var backSkin:UISkin;
      
      private var uiskin_arrow1:UISkin;
      
      private var uiskin_arrow2:UISkin;
      
      protected var head:HeroSoulTransferConfigData;
      
      private var dataList:Vector.<HeroSoulTransferConfigData>;
      
      private var NUM_TOTAL_ITEM:uint = 3;
      
      private var NUM_EACH_LINE_ITEM:uint = 3;
      
      private var SPACE_X:uint = 20;
      
      public function PageOfLinerTransfer()
      {
         super();
         this.addUI();
      }
      
      public function refresh(param1:HeroSoulTransferConfigData) : void
      {
         this.head = param1;
         var _loc2_:HeroSoulTransferConfigData = this.head;
         this.dataList = new Vector.<HeroSoulTransferConfigData>();
         while(_loc2_)
         {
            this.dataList.push(_loc2_);
            _loc2_ = _loc2_.after;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.dataList.length)
         {
            if(!this.dataList[_loc3_].transfered)
            {
               this.indexer.currentPage = Math.floor(_loc3_ / this.NUM_EACH_LINE_ITEM) + 1;
               break;
            }
            _loc3_++;
         }
         this.indexer.refreshPageInfo(Math.ceil(this.dataList.length / this.NUM_EACH_LINE_ITEM),this.indexer.currentPage);
         this.refeshCurrentUIList();
      }
      
      private function refeshCurrentUIList() : void
      {
         var _loc3_:ListItemOfLinerTransfer = null;
         var _loc1_:uint = 0;
         var _loc2_:int = (this.indexer.currentPage - 1) * this.NUM_TOTAL_ITEM;
         while(_loc2_ < this.indexer.currentPage * this.NUM_TOTAL_ITEM)
         {
            _loc3_ = this.uiList[_loc1_];
            if(_loc2_ < this.dataList.length)
            {
               _loc3_.refresh(this.dataList[_loc2_]);
               if(!_loc3_.visible)
               {
                  _loc3_.visible = true;
               }
               if(_loc1_ == 1)
               {
                  this.uiskin_arrow1.visible = true;
               }
               else if(_loc1_ == 2)
               {
                  this.uiskin_arrow2.visible = true;
               }
            }
            else
            {
               _loc3_.reset();
               _loc3_.visible = false;
               if(_loc1_ == 1)
               {
                  this.uiskin_arrow1.visible = false;
               }
               else if(_loc1_ == 2)
               {
                  this.uiskin_arrow2.visible = false;
               }
            }
            _loc1_++;
            _loc2_++;
         }
      }
      
      private function addUI() : void
      {
         var _loc2_:ListItemOfLinerTransfer = null;
         this.backSkin = UIManager.getUISkin("hero_soul_transfer_line_main_back");
         this.backSkin.x = 9;
         this.backSkin.y = 71;
         this.addChild(this.backSkin);
         this.indexer = new PageIndexerOfLinerTransfer();
         this.addChild(this.indexer);
         this.uiskin_arrow1 = UIManager.getUISkin("arrow");
         this.uiskin_arrow1.x = 238;
         this.uiskin_arrow1.y = 217;
         this.uiskin_arrow1.width = 27;
         this.uiskin_arrow1.height = 49;
         this.addChild(this.uiskin_arrow1);
         this.uiskin_arrow2 = UIManager.getUISkin("arrow");
         this.uiskin_arrow2.x = 453;
         this.uiskin_arrow2.y = 217;
         this.uiskin_arrow2.width = 27;
         this.uiskin_arrow2.height = 49;
         this.addChild(this.uiskin_arrow2);
         this.indexer.leftClickCallBack = this.onLeftButtonClick;
         this.indexer.rightClickCallBack = this.onRightButtonClick;
         this.box = new UIBox();
         this.box.x = 34;
         this.box.y = 82;
         this.addChild(this.box);
         this.box.styleToLine(this.NUM_EACH_LINE_ITEM);
         this.box.lineSpace = this.SPACE_X;
         this.uiList = new Vector.<ListItemOfLinerTransfer>();
         var _loc1_:int = 0;
         while(_loc1_ < this.NUM_TOTAL_ITEM)
         {
            _loc2_ = new ListItemOfLinerTransfer();
            this.uiList.push(_loc2_);
            this.box.addChild(_loc2_);
            _loc1_++;
         }
      }
      
      private function removeUI() : void
      {
      }
      
      private function onLeftButtonClick() : void
      {
         this.refeshCurrentUIList();
      }
      
      private function onRightButtonClick() : void
      {
         this.refeshCurrentUIList();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.uiList = null;
         this.dataList = null;
      }
   }
}

