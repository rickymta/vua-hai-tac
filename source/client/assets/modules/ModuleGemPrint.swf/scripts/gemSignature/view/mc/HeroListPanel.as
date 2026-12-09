package gemSignature.view.mc
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.group.HeroDetailData;
   import gemSignature.manager.GemPrintManager;
   import gemSignature.view.component.HeroPanelMC;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   
   public class HeroListPanel extends UISprite
   {
      
      private var _top:Number = 5;
      
      private var _buttom:Number = 5;
      
      private var _left:Number = 5;
      
      private var _right:Number = 5;
      
      private var _distanceH:Number = 3;
      
      private var _distanceV:Number = 5;
      
      private var _data:Array;
      
      private var selectedPos:int;
      
      private const ROWNUM:int = 2;
      
      private const LINENUM:int = 5;
      
      private var persons:Array;
      
      private var _heroMC:HeroPanelMC;
      
      public function HeroListPanel()
      {
         var _loc2_:PersonSlot = null;
         super();
         this._heroMC = new HeroPanelMC();
         this.addChild(this._heroMC);
         this._heroMC.heroList.lineMaxChildrenNumber = this.ROWNUM;
         this._heroMC.heroList.rowMaxChildrenNumber = this.LINENUM;
         this._heroMC.heroList.lineSpace = this._distanceH;
         this._heroMC.heroList.rowSpace = this._distanceV;
         this.persons = [];
         var _loc1_:uint = 0;
         while(_loc1_ < this.ROWNUM * this.LINENUM)
         {
            _loc2_ = new PersonSlot();
            _loc2_.setSize(50,50);
            this._heroMC.heroList.addChild(_loc2_);
            this.persons.push(_loc2_);
            _loc1_++;
         }
         this._heroMC.btn_page.addEventListener(MouseEvent.CLICK,this.freshPageData);
      }
      
      public function clickRoleHero() : void
      {
         PersonSlot(this.persons[0]).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function setHerosInfo(param1:Array) : void
      {
         this._data = param1;
         this._heroMC.btn_page.init(1,Math.ceil(param1.length / (this.ROWNUM * this.LINENUM)));
         this.freshPageData(null);
      }
      
      private function freshPageData(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:PersonSlot = null;
         var _loc2_:uint = (this._heroMC.btn_page.currentPage - 1) * this.ROWNUM * this.LINENUM;
         var _loc3_:uint = this._heroMC.btn_page.currentPage * this.ROWNUM * this.LINENUM;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = _loc2_ % (this.ROWNUM * this.LINENUM);
            _loc5_ = this.persons[_loc4_];
            if(this._data[_loc2_])
            {
               if(_loc2_ == this.selectedPos)
               {
                  this.persons[_loc4_].filters = [FilterLib.glow_inner_0xFF9900];
               }
               else
               {
                  this.persons[_loc4_].filters = [];
               }
               _loc5_.visible = true;
               _loc5_.name = HeroDetailData(this._data[_loc2_]).hid.toString();
               _loc5_.setItem(this._data[_loc2_],false,false);
               _loc5_.addEventListener(MouseEvent.CLICK,this.onClickHero);
            }
            else
            {
               _loc5_.visible = false;
               this.persons[_loc4_].filters = [];
            }
            _loc2_++;
         }
      }
      
      private function onClickHero(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.selectedPos % (this.ROWNUM * this.LINENUM);
         this.persons[_loc2_] && (this.persons[_loc2_].filters = []);
         this.selectedPos = (this._heroMC.btn_page.currentPage - 1) * (this.ROWNUM * this.LINENUM) + this.persons.indexOf(param1.currentTarget);
         this.persons[this.selectedPos % (this.ROWNUM * this.LINENUM)].filters = [FilterLib.glow_inner_0xFF9900];
         dispatchEvent(new DataEvent(GemPrintManager.SELECT_HERO,true,false,param1.currentTarget.name));
      }
      
      public function clearSelectHero() : void
      {
         var _loc1_:PersonSlot = this.persons[this.selectedPos % (this.ROWNUM * this.LINENUM)] as PersonSlot;
         _loc1_ && (_loc1_.filters = []);
         this.selectedPos = 0;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         while(this.persons.length)
         {
            this.persons.pop();
         }
         this.persons = null;
      }
   }
}

