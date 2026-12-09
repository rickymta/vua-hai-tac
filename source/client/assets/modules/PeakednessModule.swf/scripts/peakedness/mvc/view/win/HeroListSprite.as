package peakedness.mvc.view.win
{
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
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
      
      public function HeroListSprite()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc1_.setSize(140,378);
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
         this.btn_page.y = 340;
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         var _loc3_:Label = addChild(new Label(Globalization.getString("formation.10"),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.y = 320;
         _loc3_.x = 13;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._herosData);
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
      
      public function addIcon(param1:int) : void
      {
         var _loc3_:UISkin = null;
         var _loc2_:PersonSlot = this._heroList.getChildByName("hero_" + param1) as PersonSlot;
         if(_loc2_)
         {
            _loc3_ = (_loc2_ as PersonSlot).addChild(UIManager.getUISkin("bj_2")) as UISkin;
            _loc3_.x = 30;
            _loc2_.dragable = false;
         }
         this._selectHero.push(param1);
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
      
      public function clearIcon(param1:Array) : void
      {
         var _loc4_:PersonSlot = null;
         var _loc5_:HeroDetailData = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._selectHero.length)
         {
            _loc4_ = this._heroList.getChildByName("hero_" + this._selectHero[_loc2_]) as PersonSlot;
            if(_loc4_)
            {
               _loc4_.removeChildAt(_loc4_.numChildren - 1);
               _loc4_.dragable = true;
            }
            _loc2_++;
         }
         this._selectHero = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = param1[_loc3_];
            this.addIcon(_loc5_.hid);
            _loc3_++;
         }
      }
   }
}

