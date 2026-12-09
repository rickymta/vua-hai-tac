package manlymodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.view.utils.GL;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   
   public class MyManlyHeroComp extends UISprite
   {
      
      private const PAGENUM:int = 10;
      
      private var _heroList:UIBox;
      
      private var _btn_page:PageNavigator;
      
      private var _herosData:Array;
      
      private var lastHtid:int;
      
      public var firstModeId:int = 0;
      
      public var isAdvance:Boolean;
      
      private var heroArr:Array = [];
      
      private var clickHtid:int;
      
      public function MyManlyHeroComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc1_.setSize(140,438);
         var _loc2_:Label = addChild(new Label(GL.HERO_LIST,TextFormatLib.format_0xebce82_12px)) as Label;
         _loc2_.x = 20;
         _loc2_.y = 2;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.width = 102;
         _loc2_.height = 20;
         this._heroList = addChild(new UIBox()) as UIBox;
         this._heroList.lineMaxChildrenNumber = 2;
         this._heroList.rowMaxChildrenNumber = 5;
         this._heroList.leftSpace = 9;
         this._heroList.topSpace = 0;
         this._heroList.lineSpace = 11;
         this._heroList.rowSpace = 8;
         this._heroList.x = 5;
         this._heroList.y = 46;
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 15;
         this._btn_page.y = 395;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._herosData);
      }
      
      public function setData(param1:Array) : void
      {
         this._herosData = param1;
         this._btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         this.freshData(param1);
         if(this.heroArr.length != 0)
         {
            this.clickHtid = this.heroArr[0].hero.htid;
            this.heroArr[0].filters = [FilterLib.glow_inner_0xFF9900];
         }
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PersonSlot = null;
         this.heroArr = [];
         this._heroList.dispose();
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_])
            {
               if(this.isAdvance)
               {
                  _loc6_ = int(param1[_loc3_]);
               }
               else
               {
                  _loc6_ = int(param1[_loc3_].htid);
               }
               _loc7_ = new PersonSlot();
               _loc7_.setManlyIcon(_loc6_);
               if(this.isAdvance)
               {
                  _loc7_.setItem(new HeroDetailData({"htid":_loc6_}),false,false,true);
                  _loc7_.addEventListener(MouseEvent.CLICK,this.onSelectHandler);
                  _loc7_.setSize(50,50);
                  this._heroList.addChild(_loc7_);
               }
               else
               {
                  _loc7_.setItem(MainData.getInstance().groupData.indexHeroByHtid(_loc6_),false,false,true);
                  _loc7_.addEventListener(MouseEvent.CLICK,this.onSelectHandler);
                  _loc7_.setSize(50,50);
                  this._heroList.addChild(_loc7_);
                  if(this.firstModeId == 0)
                  {
                     this.firstModeId = _loc6_;
                  }
                  if(this.clickHtid != 0)
                  {
                     if(_loc7_.hero == null)
                     {
                        _loc7_.filters = [];
                     }
                     else if(_loc7_.hero.htid == this.clickHtid)
                     {
                        _loc7_.filters = [FilterLib.glow_inner_0xFF9900];
                     }
                     else
                     {
                        _loc7_.filters = [];
                     }
                  }
                  this.heroArr.push(_loc7_);
               }
            }
            _loc3_++;
         }
      }
      
      public function setSelected() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.heroArr.length)
         {
            this.heroArr[_loc1_].filters = [];
            _loc1_++;
         }
         if(this.heroArr.length != 0)
         {
            this.clickHtid = this.heroArr[0].hero.htid;
            this.heroArr[0].filters = [FilterLib.glow_inner_0xFF9900];
         }
      }
      
      private function onSelectHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.heroArr.length)
         {
            this.heroArr[_loc2_].filters = [];
            _loc2_++;
         }
         this.clickHtid = param1.currentTarget.hero.htid;
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this.lastHtid = param1.currentTarget.hero.htid;
         AppFacade.instance.sendNotification(NoticeConst.SELECT_MANLY_HERO,this.lastHtid);
      }
   }
}

