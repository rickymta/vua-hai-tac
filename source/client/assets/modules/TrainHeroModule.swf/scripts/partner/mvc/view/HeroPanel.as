package partner.mvc.view
{
   import flash.display.Bitmap;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.data.group.TrainingHeroData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   import partner.mvc.mc.HeroPanelMC;
   import util.Globalization;
   
   public class HeroPanel extends UISprite
   {
      
      public static const TRAINING_HERO:String = "training_Hero";
      
      public static const SELECTED_HERO_CHANGE:String = "selectHero_Change";
      
      private var space:int = 3;
      
      private var icons:Array;
      
      private var _selectedHero:HeroDetailData;
      
      private const PAGENUM:int = 10;
      
      private var heroDts:Array;
      
      private var currentMC:String = "";
      
      private var heroMC:HeroPanelMC;
      
      private var trainHeros:Array;
      
      public function HeroPanel()
      {
         super();
         this.heroMC = new HeroPanelMC();
         addChild(this.heroMC);
         this.resetUIboxSpace();
         this.icons = new Array();
         this.heroMC.btn_training.enabled = false;
         this.heroMC.btn_training.addEventListener(MouseEvent.CLICK,this.training_Handler);
         this.heroMC.btn_training.setToolTip(Globalization.getString("trainHero.61"));
         this.heroMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:PersonSlot = null;
         this.heroMC.heroList.dispose();
         var _loc2_:int = int(this.heroMC.pageBtn.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         while(_loc3_ < _loc4_)
         {
            if(this.heroDts[_loc3_])
            {
               _loc5_ = new PersonSlot();
               _loc5_.name = "hero_" + HeroData(this.heroDts[_loc3_]).hid;
               _loc5_.setItem(this.heroDts[_loc3_],true,false);
               _loc5_.setSize(50,50);
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickHero_Handler);
               this.heroMC.heroList.addChild(_loc5_);
               if(Boolean(this.selectedHero) && HeroData(this.heroDts[_loc3_]).hid == this.selectedHero.hid)
               {
                  _loc5_.filters = [FilterLib.glow_inner_0xFF9900];
               }
               if(_loc3_ == 0 && this.selectedHero == null)
               {
                  _loc5_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
            }
            _loc3_++;
         }
         this.addIconForTrainingHero(this.trainHeros);
      }
      
      private function training_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(TRAINING_HERO,false,false,this.selectedHero.hid.toString()));
      }
      
      public function setData(param1:Array, param2:int, param3:Array) : void
      {
         this.heroDts = param1;
         this.trainHeros = param3;
         this.heroMC.pageBtn.init(1,Math.ceil(param2 / this.PAGENUM));
         this.changePageHandler(null);
         this.heroMC.txt_heroNum.text = param1.length + "/" + param2;
      }
      
      private function clickHero_Handler(param1:MouseEvent) : void
      {
         this.resetGlowFilter();
         this.currentMC = param1.currentTarget.name;
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this.selectedHero = PersonSlot(param1.currentTarget).getData().hero;
         if(param1.currentTarget.getChildByName(this.selectedHero.hid))
         {
            this.heroMC.btn_training.enabled = false;
         }
         else
         {
            this.heroMC.btn_training.enabled = true;
         }
         dispatchEvent(new DataEvent(SELECTED_HERO_CHANGE,false,false,this.selectedHero.hid.toString()));
      }
      
      public function resetGlowFilter() : void
      {
         if(this.heroMC.heroList.getChildByName(this.currentMC))
         {
            this.heroMC.heroList.getChildByName(this.currentMC).filters = [];
         }
         this.currentMC = "";
         this.heroMC.btn_training.enabled = false;
      }
      
      public function addIconForTrainingHero(param1:Array) : void
      {
         var _loc3_:TrainingHeroData = null;
         var _loc4_:Bitmap = null;
         this.trainHeros = param1;
         this.deleteHerosIcon();
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_];
            if(this.heroMC.heroList.getChildByName("hero_" + _loc3_.id))
            {
               _loc4_ = UIManager.getUISkin("bj_2");
               _loc4_.name = _loc3_.id.toString();
               _loc4_.x = 28;
               _loc4_.y = -2;
               UISprite(this.heroMC.heroList.getChildByName("hero_" + _loc3_.id)).addChild(_loc4_);
               this.icons.push(_loc4_);
            }
            _loc2_++;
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
      
      public function resetUIboxSpace() : void
      {
         this.heroMC.heroList.lineMaxChildrenNumber = 2;
         this.heroMC.heroList.rowMaxChildrenNumber = 5;
         this.heroMC.heroList.lineSpace = this.space;
         this.heroMC.heroList.rowSpace = this.space;
         this.heroMC.heroList.leftSpace = 6;
         this.heroMC.heroList.topSpace = 5;
      }
      
      public function get selectedHero() : HeroDetailData
      {
         return this._selectedHero;
      }
      
      public function set selectedHero(param1:HeroDetailData) : void
      {
         this._selectedHero = param1;
      }
   }
}

