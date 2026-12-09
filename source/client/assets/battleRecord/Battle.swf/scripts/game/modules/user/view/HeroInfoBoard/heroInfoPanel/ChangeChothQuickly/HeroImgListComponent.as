package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.modules.user.view.PageIndexer;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mx.binding.utils.ChangeWatcher;
   import util.DisplayHelper;
   
   public class HeroImgListComponent extends UISprite
   {
      
      private var imgList:Vector.<HeroHeadImgComponent>;
      
      private var groupWatcher:ChangeWatcher;
      
      private var container:UIBox;
      
      private var selectItem:HeroHeadImgComponent;
      
      private var pageIndexer:PageIndexer;
      
      private var currentPage:int;
      
      private var totalPage:int;
      
      public function HeroImgListComponent(param1:String = "")
      {
         super();
         this.imgList = new Vector.<HeroHeadImgComponent>();
         this.addUI();
         this.updateUIData();
      }
      
      public function setSelectByPosition(param1:uint) : void
      {
         if(this.selectItem)
         {
            if(this.selectItem != this.imgList[param1])
            {
               this.selectItem.reset();
            }
         }
         this.selectItem = this.imgList[param1];
         this.selectItem.clickState();
         this.dispatchEvent(new HeroSelectedEvent(this.selectItem.id,this.selectItem.selected));
      }
      
      public function setSelectByHeroid(param1:uint) : void
      {
         var _loc6_:HeroHeadImgComponent = null;
         var _loc2_:Array = MainData.getInstance().groupData.list;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if((_loc2_[_loc4_] as HeroDetailData).hid == param1)
            {
               if(_loc4_ >= 10)
               {
                  this.currentPage = Math.floor(_loc4_ / 10);
                  this.refreshHeroPageItems();
                  this.setSelectByPosition(_loc4_ % 10);
                  return;
               }
               break;
            }
            _loc4_++;
         }
         _loc3_ = int(this.imgList.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = this.imgList[_loc5_];
            if(_loc6_.id == param1)
            {
               if(this.selectItem)
               {
                  if(this.selectItem != this.imgList[param1])
                  {
                     this.selectItem.reset();
                  }
               }
               this.selectItem = _loc6_;
               this.selectItem.clickState();
               this.dispatchEvent(new HeroSelectedEvent(this.selectItem.id,this.selectItem.selected));
               return;
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         this.removeAllImg();
         this.releaseBind();
         super.dispose();
      }
      
      private function addUI() : void
      {
         if(!this.container)
         {
            this.container = new UIBox();
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
         this.container.styleToLine(2);
         this.container.rowSpace = -1;
         this.container.lineSpace = -1;
         this.container.y = 25;
         if(!this.pageIndexer)
         {
            this.pageIndexer = new PageIndexer();
            this.addChild(this.pageIndexer);
            this.pageIndexer.y = 299;
            this.pageIndexer.x = 2;
            this.pageIndexer.leftCallBack = this.onLeftClick;
            this.pageIndexer.rightCallBack = this.onRightClick;
         }
      }
      
      private function removeUI() : void
      {
         this.removeAllImg();
      }
      
      private function updateUIData() : void
      {
         if(Boolean(MainData.getInstance().groupData) && Boolean(MainData.getInstance().groupData.list))
         {
            this.totalPage = Math.ceil(MainData.getInstance().groupData.numHeros() / MainData.getInstance().groupData.baseHeroMaxNum);
            this.currentPage = 0;
            this.refreshHeroPageItems();
         }
      }
      
      private function removeAllImg() : void
      {
         var _loc1_:uint = this.imgList.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(this.imgList[_loc2_])
            {
               DisplayHelper.removeFromStage(this.imgList[_loc2_]);
               this.removeInterestListeners(this.imgList[_loc2_]);
               this.imgList[_loc2_].dispose();
            }
            _loc2_++;
         }
         this.imgList = new Vector.<HeroHeadImgComponent>();
      }
      
      private function bind() : void
      {
      }
      
      private function onRefresh(param1:HeroDetailData = null) : void
      {
         this.updateUIData();
      }
      
      private function releaseBind() : void
      {
         if(this.groupWatcher)
         {
            this.groupWatcher.unwatch();
            this.groupWatcher = null;
         }
      }
      
      protected function addInterestListeners(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.addEventListener(MouseEvent.CLICK,this.onSelect);
         }
      }
      
      protected function removeInterestListeners(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.removeEventListener(MouseEvent.CLICK,this.onSelect);
         }
      }
      
      private function refreshHeroPageItems() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:HeroHeadImgComponent = null;
         this.removeAllImg();
         var _loc1_:Vector.<HeroDetailData> = MainData.getInstance().groupData.getHeroList(this.currentPage * 10,10);
         if(Boolean(_loc1_) && _loc1_.length > 0)
         {
            _loc2_ = _loc1_.length;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = uint((_loc1_[_loc3_] as HeroDetailData).hid);
               _loc5_ = uint((_loc1_[_loc3_] as HeroDetailData).htid);
               _loc6_ = new HeroHeadImgComponent(_loc4_,_loc5_);
               this.container.addChild(_loc6_);
               this.imgList.push(_loc6_);
               this.addInterestListeners(_loc6_);
               _loc3_++;
            }
         }
         this.pageIndexer.pageInfo.text = this.currentPage + 1 + "/" + this.totalPage;
      }
      
      private function onLeftClick() : void
      {
         var _loc1_:int = this.currentPage;
         if(MainData.getInstance().groupData.maxHeroNum > MainData.getInstance().groupData.baseHeroMaxNum && MainData.getInstance().groupData.numHeros() > MainData.getInstance().groupData.baseHeroMaxNum)
         {
            --this.currentPage;
            if(this.currentPage < 0)
            {
               this.currentPage = 0;
            }
            if(_loc1_ != this.currentPage)
            {
               this.refreshHeroPageItems();
               this.setSelectByPosition(0);
            }
         }
      }
      
      private function onRightClick() : void
      {
         var _loc1_:int = this.currentPage;
         if(MainData.getInstance().groupData.maxHeroNum > MainData.getInstance().groupData.baseHeroMaxNum && MainData.getInstance().groupData.numHeros() > MainData.getInstance().groupData.baseHeroMaxNum)
         {
            ++this.currentPage;
            if(this.currentPage >= this.totalPage)
            {
               this.currentPage = this.totalPage - 1;
            }
            if(_loc1_ != this.currentPage)
            {
               this.refreshHeroPageItems();
               this.setSelectByPosition(0);
            }
         }
      }
      
      protected function onSelect(param1:MouseEvent) : void
      {
         if(this.selectItem)
         {
            if(this.selectItem != param1.currentTarget as HeroHeadImgComponent)
            {
               this.selectItem.reset();
            }
         }
         this.selectItem = param1.currentTarget as HeroHeadImgComponent;
         this.dispatchEvent(new HeroSelectedEvent(this.selectItem.id,this.selectItem.selected));
      }
   }
}

