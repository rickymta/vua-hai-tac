package ordeal.mvc.view.ui.formation
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class HeroListSprite extends UISprite
   {
      
      private const PAGENUM:int = 10;
      
      private var _heroList:UIBox;
      
      public var btn_page:PageNavigator;
      
      private var _herosData:Array;
      
      private var _selectHero:Array = [];
      
      private var _dragable:Boolean = true;
      
      private var _tipSpt:UISprite;
      
      public function HeroListSprite()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pertnerListbg")) as UISkin;
         _loc1_.setSize(140,387);
         var _loc2_:Label = addChild(new Label(Globalization.getString("expeditionWorld.54"),TextFormatLib.format_0xebce82_12px)) as Label;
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
         this._heroList.rowSpace = 14;
         this._heroList.x = 5;
         this._heroList.y = 26;
         this.btn_page = addChild(new PageNavigator()) as PageNavigator;
         this.btn_page.x = 15;
         this.btn_page.y = 348;
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         var _loc3_:Label = addChild(new Label(Globalization.getString("formation.10"),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.y = 324;
         _loc3_.x = 13;
         this._tipSpt = new UISprite();
         var _loc4_:UISkin = UIManager.getUISkin("info_bg");
         this._tipSpt.addChild(_loc4_);
         _loc4_.setSize(135,40);
         var _loc5_:Label = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._tipSpt.addChild(_loc5_);
         _loc5_.width = 120;
         _loc5_.wordWrap = true;
         _loc5_.x = 10;
         _loc5_.y = 5;
         _loc5_.text = Globalization.getString("pertnerOrdeal.32");
         this.addChild(this._tipSpt);
         this._tipSpt.visible = false;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._herosData);
         AppFacade.instance.sendNotification(NoticeConst.SC_PERTNERORDEAL_FIGHT_REFRESHLIST);
      }
      
      public function setData(param1:Array) : void
      {
         this._herosData = param1;
         this.btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var page:int;
         var i:int;
         var maxNum:int;
         var hid:int = 0;
         var person:PersonSlot = null;
         var selectIcon:UISkin = null;
         var data:Array = param1;
         this._heroList.dispose();
         page = int(this.btn_page.currentPage);
         i = (page - 1) * this.PAGENUM;
         maxNum = page * this.PAGENUM;
         while(i < maxNum)
         {
            if(data[i])
            {
               hid = int(HeroDetailData(data[i]).hid);
               person = new PersonSlot();
               person.name = "hero_" + hid;
               person.setItem(data[i],true,true,true);
               person.dragable = this._dragable;
               person.setSize(50,50);
               this._heroList.addChild(person);
               if(this._selectHero.some(function(param1:*, param2:int, param3:Array):Boolean
               {
                  return param1 == hid;
               }))
               {
                  selectIcon = person.addChild(UIManager.getUISkin("bj_2")) as UISkin;
                  selectIcon.x = 30;
               }
            }
            i++;
         }
      }
      
      public function addIcon(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:UISkin = null;
         var _loc3_:PersonSlot = this._heroList.getChildByName("hero_" + param1) as PersonSlot;
         if(_loc3_)
         {
            if(param2)
            {
               _loc4_ = (_loc3_ as PersonSlot).addChild(UIManager.getUISkin("flag_selected")) as UISkin;
            }
            else
            {
               _loc4_ = (_loc3_ as PersonSlot).addChild(UIManager.getUISkin("bj_2")) as UISkin;
               _loc4_.x = 30;
            }
            _loc3_.dragable = false;
            if(param2)
            {
               _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutSlotHandler);
               _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverSlotHandler);
            }
         }
         this._selectHero.push(param1);
      }
      
      protected function onRollOverSlotHandler(param1:MouseEvent) : void
      {
         var _loc2_:PersonSlot = param1.currentTarget as PersonSlot;
         var _loc3_:Point = _loc2_.localToGlobal(new Point(0,0));
         var _loc4_:Point = this.globalToLocal(_loc3_);
         this._tipSpt.x = _loc4_.x + _loc2_.width;
         this._tipSpt.y = _loc4_.y - this._tipSpt.height;
         this._tipSpt.visible = true;
      }
      
      protected function onRollOutSlotHandler(param1:MouseEvent) : void
      {
         this._tipSpt.visible = false;
      }
      
      public function deleteIcon(param1:int) : void
      {
         var _loc2_:PersonSlot = this._heroList.getChildByName("hero_" + param1) as PersonSlot;
         if(_loc2_)
         {
            _loc2_.removeChildAt(_loc2_.numChildren - 1);
            _loc2_.dragable = true;
         }
         this._selectHero.splice(this._selectHero.indexOf(param1),1);
      }
      
      public function updateEnable(param1:Boolean) : void
      {
         var _loc2_:* = int(this._heroList.numChildren - 1);
         while(_loc2_ > -1)
         {
            this._dragable = param1;
            (this._heroList.getChildAt(_loc2_) as PersonSlot).dragable = param1;
            _loc2_--;
         }
      }
      
      public function clearIcon(param1:Array, param2:Array = null) : void
      {
         var _loc5_:PersonSlot = null;
         var _loc6_:HeroDetailData = null;
         var _loc7_:Boolean = false;
         var _loc3_:int = 0;
         while(_loc3_ < this._selectHero.length)
         {
            _loc5_ = this._heroList.getChildByName("hero_" + this._selectHero[_loc3_]) as PersonSlot;
            if(_loc5_)
            {
               _loc5_.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutSlotHandler);
               _loc5_.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverSlotHandler);
               _loc5_.removeChildAt(_loc5_.numChildren - 1);
               _loc5_.dragable = true;
            }
            _loc3_++;
         }
         this._selectHero = [];
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc6_ = param1[_loc4_];
            _loc7_ = param2[_loc4_] == 1;
            this.addIcon(_loc6_.hid,_loc7_);
            _loc4_++;
         }
      }
   }
}

