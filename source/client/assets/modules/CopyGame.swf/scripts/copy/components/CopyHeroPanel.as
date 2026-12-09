package copy.components
{
   import copy.view.mc.HeroPanelMC;
   import copy.view.mc.MySubstitutionIcon;
   import flash.display.Bitmap;
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   
   public class CopyHeroPanel extends UISprite implements IDropable
   {
      
      private var space:int = 3;
      
      private var icons:Array;
      
      private var heroMC:HeroPanelMC;
      
      private var _herosData:Array;
      
      private const PAGENUM:int = 10;
      
      private var upFormationHeros:Array;
      
      public function CopyHeroPanel()
      {
         super();
         this.heroMC = new HeroPanelMC();
         addChild(this.heroMC);
         this.icons = new Array();
         this.heroMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._herosData);
      }
      
      public function setData(param1:Array) : void
      {
         this.heroMC.heroList.dispose();
         this.icons = [];
         this._herosData = param1;
         this.heroMC.btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:PersonSlot = null;
         this.heroMC.heroList.dispose();
         var _loc2_:int = int(this.heroMC.btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_])
            {
               _loc5_ = new PersonSlot(DragSourceTypeLib.FORMATION_HEROLIST);
               _loc5_.name = "hero_" + HeroData(param1[_loc3_]).hid;
               _loc5_.setItem(param1[_loc3_],true,true,true);
               _loc5_.enable = true;
               _loc5_.setSize(50,50);
               _loc5_.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
               _loc5_.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
               this.heroMC.heroList.addChild(_loc5_);
            }
            _loc3_++;
         }
         this.upFormationHeros && this.addIconForFormationHero(this.upFormationHeros);
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function startDragHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      public function addIconForFormationHero(param1:Array) : void
      {
         var _loc6_:String = null;
         var _loc7_:Bitmap = null;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         this.upFormationHeros = param1;
         this.deleteHerosIcon();
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            _loc7_ = null;
            if(this.heroMC.heroList.getChildByName("hero_" + param1[_loc2_]))
            {
               _loc7_ = new Bitmap(UIManager.getUISkin("bj_2").bitmapData.clone());
               _loc7_.x = 30;
               UISprite(this.heroMC.heroList.getChildByName("hero_" + param1[_loc2_])).addChild(_loc7_);
               this.icons.push(_loc7_);
            }
            _loc2_++;
         }
         var _loc3_:Object = MainData.getInstance().ownFormationsData.benchId;
         var _loc4_:int = MySubstitutionIcon.selectedFormationID;
         var _loc5_:Array = MainData.getInstance().groupData.list;
         for(_loc6_ in _loc3_)
         {
            _loc8_ = false;
            if(_loc4_ == int(_loc6_))
            {
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  if(_loc5_[_loc9_].hid == _loc3_[_loc6_])
                  {
                     _loc8_ = true;
                     if(this.heroMC.heroList.getChildByName("hero_" + _loc5_[_loc9_].hid))
                     {
                        _loc7_ = new Bitmap(UIManager.getUISkin("substitution").bitmapData.clone());
                        _loc7_.x = 30;
                        UISprite(this.heroMC.heroList.getChildByName("hero_" + _loc5_[_loc9_].hid)).addChild(_loc7_);
                        this.icons.push(_loc7_);
                        break;
                     }
                  }
                  _loc9_++;
               }
            }
            if(_loc8_)
            {
               break;
            }
         }
      }
      
      private function deleteHerosIcon() : void
      {
         var _loc1_:Bitmap = null;
         while(this.icons.length > 0)
         {
            _loc1_ = this.icons.pop();
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
         }
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:Object = param2.sourceSp.getData();
         switch(param1)
         {
            case DragManager.DROP:
               if(_loc4_.type == DragSourceTypeLib.FORMATION_HERO_LAYOUT)
               {
                  dispatchEvent(new DataEvent("underHeroFormation",false,false,HeroData(_loc4_.hero).hid.toString()));
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

