package game.modules.user.mediator
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.modules.user.model.PageInfoADT;
   import game.modules.user.view.HeroInfoWindowControlersUI;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public final class HeroListOFriendsPanelMediator extends Mediator
   {
      
      public static const NAME:String = "HeroListOFriendsPanelMediator";
      
      private var _currentSelected:uint = 0;
      
      private var currentPage:int;
      
      private var maxPage:int;
      
      public function HeroListOFriendsPanelMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST,HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT,NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS,NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         TweenMax.killChildTweensOf((this.viewComponent as HeroInfoWindowControlersUI).board);
         this.setViewComponent(null);
      }
      
      override public function setViewComponent(param1:Object) : void
      {
         super.setViewComponent(param1);
         if(this.viewComponent as HeroInfoWindowControlersUI)
         {
            if(MainData.getInstance().groupData.maxHeroNum < Environment.MAX_RECRUIT_HERO_NUM)
            {
               if(!(this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.hasEventListener(MouseEvent.CLICK))
               {
                  (this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.addEventListener(MouseEvent.CLICK,this.onAddHeroMaxNumClick);
               }
            }
            else
            {
               (this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.removeEventListener(MouseEvent.CLICK,this.onAddHeroMaxNumClick);
               (this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.enabled = false;
            }
            (this.viewComponent as HeroInfoWindowControlersUI).indexer.leftCallBack = this.onLeftPageButtonClick;
            (this.viewComponent as HeroInfoWindowControlersUI).indexer.rightCallBack = this.onRightPageButtonClick;
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:PageInfoADT = null;
         switch(param1.getName())
         {
            case NoticeConst.EXTEND_MAX_RECRUIT_HERO_NUM_SUCCESS:
               this.caculatePageNum();
               this.checkCurrentPageInfo();
               (this.viewComponent as HeroInfoWindowControlersUI).indexer.pageInfo.text = this.currentPage + 1 + "/" + this.maxPage;
               if(MainData.getInstance().groupData.maxHeroNum >= Environment.MAX_RECRUIT_HERO_NUM)
               {
                  (this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.removeEventListener(MouseEvent.CLICK,this.onAddHeroMaxNumClick);
                  (this.viewComponent as HeroInfoWindowControlersUI).addHeroesMaxNumButton.enabled = false;
               }
               break;
            case NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO_SUCCESS:
               _loc2_ = MainData.getInstance().groupData.roleModle;
               TweenMax.killChildTweensOf((this.viewComponent as HeroInfoWindowControlersUI).board);
               if((this.viewComponent as HeroInfoWindowControlersUI).board.currentSelectItem)
               {
                  this.tweenToBig((this.viewComponent as HeroInfoWindowControlersUI).board.currentSelectItem);
               }
               break;
            case HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST:
               _loc3_ = param1.getBody() as PageInfoADT;
               if(_loc3_)
               {
                  this._currentSelected = _loc3_.selectedHid;
                  this.currentPage = _loc3_.pageNum;
                  this.caculatePageNum();
                  this.checkCurrentPageInfo();
                  this.refreshHeroPageItems(true);
                  (this.viewComponent as HeroInfoWindowControlersUI).board.setSeletedByHeroid(this._currentSelected);
                  break;
               }
               throw new Error("::bug id : 2012-7-18 11:55:06");
            case HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT:
               this.caculatePageNum();
               this.checkCurrentPageInfo();
               this.refreshHeroPageItems(true);
               (this.viewComponent as HeroInfoWindowControlersUI).board.setSeletedByHeroid(this._currentSelected);
         }
      }
      
      private function refreshHeroPageItems(param1:Boolean = false) : void
      {
         var _loc2_:Vector.<uint> = MainData.getInstance().groupData.getHeroidList(this.currentPage * 10,10);
         if(Boolean(_loc2_) && _loc2_.length > 0)
         {
            if(!param1 || _loc2_.indexOf(this._currentSelected) < 0)
            {
               this._currentSelected = _loc2_[0];
            }
         }
         else
         {
            this._currentSelected = 0;
         }
         (this.viewComponent as HeroInfoWindowControlersUI).indexer.pageInfo.text = this.currentPage + 1 + "/" + this.maxPage;
         (this.viewComponent as HeroInfoWindowControlersUI).board.refreshData(_loc2_);
         (this.viewComponent as HeroInfoWindowControlersUI).board.selectedChangeCallBack = this.onHeroSelectChange;
         if(this._currentSelected > 0)
         {
            (this.viewComponent as HeroInfoWindowControlersUI).board.setSeletedByHeroid(this._currentSelected);
         }
      }
      
      private function caculatePageNum() : void
      {
         this.maxPage = Math.ceil(MainData.getInstance().groupData.numHeros() / MainData.getInstance().groupData.baseHeroMaxNum);
      }
      
      private function checkCurrentPageInfo() : void
      {
         if(this.currentPage >= this.maxPage)
         {
            this.currentPage = 0;
         }
         if(this.currentPage < 0)
         {
            this.currentPage = 0;
         }
      }
      
      private function tweenToBig(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "color":16776960,
               "inner":true,
               "alpha":1,
               "blurX":8,
               "blurY":8,
               "strength":3
            },
            "onComplete":this.tweenToSmall,
            "onCompleteParams":[param1]
         });
      }
      
      private function tweenToSmall(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "inner":true,
               "blurX":2,
               "blurY":2
            },
            "onComplete":this.tweenToBig1,
            "onCompleteParams":[param1]
         });
      }
      
      private function tweenToBig1(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "color":16776960,
               "inner":true,
               "alpha":1,
               "blurX":8,
               "blurY":8,
               "strength":3
            },
            "onComplete":this.tweenToSmall1,
            "onCompleteParams":[param1]
         });
      }
      
      private function tweenToSmall1(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "inner":true,
               "blurX":2,
               "blurY":2
            },
            "onComplete":this.removeTweenEffect,
            "onCompleteParams":[param1]
         });
      }
      
      private function removeTweenEffect(param1:DisplayObject) : void
      {
         TweenMax.killTweensOf(param1);
         param1.filters = [];
      }
      
      private function onLeftPageButtonClick() : void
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
            }
         }
      }
      
      private function onRightPageButtonClick() : void
      {
         var _loc1_:int = this.currentPage;
         if(MainData.getInstance().groupData.maxHeroNum > MainData.getInstance().groupData.baseHeroMaxNum && MainData.getInstance().groupData.numHeros() > MainData.getInstance().groupData.baseHeroMaxNum)
         {
            ++this.currentPage;
            if(this.currentPage >= this.maxPage)
            {
               this.currentPage = this.maxPage - 1;
            }
            if(_loc1_ != this.currentPage)
            {
               this.refreshHeroPageItems();
            }
         }
      }
      
      protected function onAddHeroMaxNumClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.sendNotification(NoticeConst.SHOW_EXTENDS_MAX_HEROES_NUM_WINDOW);
      }
      
      private function onHeroSelectChange(param1:uint) : void
      {
         this._currentSelected = param1;
         AppFacade.instance.sendNotification(HeroesInfoMediator.REFRESH_HERO_SELECTES_CHANGE,param1);
      }
      
      public function get pageInfoADT() : PageInfoADT
      {
         var _loc1_:PageInfoADT = new PageInfoADT();
         _loc1_.selectedHid = this._currentSelected;
         _loc1_.pageNum = this.currentPage;
         return _loc1_;
      }
   }
}

