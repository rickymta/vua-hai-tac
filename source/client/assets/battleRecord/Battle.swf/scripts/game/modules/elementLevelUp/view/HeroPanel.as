package game.modules.elementLevelUp.view
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.drag.DragSourceTypeLib;
   import game.events.PageNavigatorEvent;
   import game.modules.elementLevelUp.view.component.HeroPanelMC;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   
   public class HeroPanel extends Sprite
   {
      
      private var _space:int = 3;
      
      private var _icons:Array;
      
      private var _heroMC:HeroPanelMC;
      
      private var _selectedHeroID:int;
      
      private var _data:Array;
      
      private var PAGE_NUM:int = 12;
      
      public function HeroPanel()
      {
         super();
         this._heroMC = new HeroPanelMC();
         this.addChild(this._heroMC);
         this._heroMC.heroList.lineMaxChildrenNumber = 2;
         this._heroMC.heroList.rowMaxChildrenNumber = 6;
         this._heroMC.heroList.lineSpace = this._space;
         this._heroMC.heroList.rowSpace = this._space;
         this._heroMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this._heroMC.btn_page.init(1,1);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:PersonSlot = null;
         this._heroMC.heroList.dispose();
         var _loc2_:int = int(this._heroMC.btn_page.currentPage);
         var _loc3_:int = this.PAGE_NUM * (_loc2_ - 1);
         var _loc4_:int = this.PAGE_NUM * _loc2_;
         while(_loc3_ < _loc4_)
         {
            if(this._data[_loc3_])
            {
               _loc5_ = new PersonSlot(DragSourceTypeLib.FORMATION_HEROLIST);
               _loc5_.name = HeroData(this._data[_loc3_]).hid.toString();
               _loc5_.setItem(this._data[_loc3_],false);
               _loc5_.setSize(50,50);
               if(this._selectedHeroID == HeroData(this._data[_loc3_]).hid)
               {
                  _loc5_.filters = [FilterLib.glow_inner_0xFF9900];
               }
               _loc5_.setToolTip("Lv." + HeroData(this._data[_loc3_]).level + " " + HeroData(this._data[_loc3_]).name,UISprite.RIGHT_MIDDLE);
               addChildAt(_loc5_,0);
               this._heroMC.heroList.addChild(_loc5_);
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickHandler);
               if(_loc3_ == 0 && this._selectedHeroID == 0)
               {
                  _loc5_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
            }
            _loc3_++;
         }
      }
      
      public function setData(param1:Array) : void
      {
         this._data = param1;
         this._heroMC.btn_page.init(1,Math.ceil(this._data.length / this.PAGE_NUM));
         this.changePageHandler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:PersonSlot = this._heroMC.heroList.getChildByName(this._selectedHeroID.toString()) as PersonSlot;
         _loc2_ && (_loc2_.filters = []);
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this._selectedHeroID = int(param1.currentTarget.name);
         dispatchEvent(new DataEvent(DataEvent.DATA,false,false,param1.currentTarget.name));
      }
      
      public function clearSelectHero() : void
      {
         var _loc1_:PersonSlot = this._heroMC.heroList.getChildByName(this._selectedHeroID.toString()) as PersonSlot;
         _loc1_ && (_loc1_.filters = []);
         this._selectedHeroID = 0;
      }
   }
}

