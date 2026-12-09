package ordeal.mvc.view.ui.formation
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.data.skill.SkillInfoADT;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import ordeal.mvc.data.PertnerOrdealGiftInfoADT;
   import ordeal.mvc.event.DropEvent;
   import util.Globalization;
   
   public class FormationBattleSlot extends PersonSlot
   {
      
      public static const STATE_UNUSE:int = 1;
      
      public static const STATE_DRAG:int = 2;
      
      private var _sortMC:UISkin;
      
      private var _isEnemy:Boolean;
      
      private var _heroTips:MonsterTips;
      
      private var isReplaceHero:Boolean;
      
      public function FormationBattleSlot(param1:Boolean = false)
      {
         super();
         dragable = false;
         var _loc2_:UISkin = addChildAt(UIManager.getUISkin("formation_bg"),1) as UISkin;
         this._isEnemy = param1;
         this.mouseChildren = true;
         this._heroTips = new MonsterTips();
         this._heroTips.visible = false;
         if(this._isEnemy)
         {
            this.addChild(this._heroTips);
         }
         this.addEventListener(DropEvent.REPLACEHERO,this.onReplaceHero);
      }
      
      protected function onReplaceHero(param1:DropEvent) : void
      {
         this.isReplaceHero = true;
         var _loc2_:HeroDetailData = param1.hero;
         if(_loc2_)
         {
            this.addItem(_loc2_,true,true,true);
         }
         else
         {
            this.clearInfo();
         }
      }
      
      public function get isEnemy() : Boolean
      {
         return this._isEnemy;
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this._sortMC && this._sortMC.parent && removeChild(this._sortMC);
         this._sortMC = null;
         _slotbg.parent && removeChild(_slotbg);
      }
      
      public function updateState(param1:int) : void
      {
         switch(param1)
         {
            case STATE_UNUSE:
               dragable = false;
               break;
            case STATE_DRAG:
               dragable = true;
         }
      }
      
      public function updateSort(param1:int) : void
      {
         if(param1 == 0)
         {
            this._sortMC && this._sortMC.parent && removeChild(this._sortMC);
            this._sortMC = null;
         }
         else
         {
            this._sortMC = addChild(UIManager.getUISkin("sort_" + param1)) as UISkin;
            this._sortMC.x = 60;
         }
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:PersonSlot = null;
         var _loc5_:HeroDetailData = null;
         var _loc6_:HeroDetailData = null;
         if(!this._isEnemy)
         {
            switch(param1)
            {
               case DragManager.DROP:
                  if(_receiveDrag)
                  {
                     _loc4_ = param2.sourceSp as PersonSlot;
                     _loc5_ = _loc4_.hero as HeroDetailData;
                     if(_loc4_ is FormationBattleSlot)
                     {
                        _loc4_.dispatchEvent(new DropEvent(DropEvent.REPLACEHERO,hero));
                        this.addItem(_loc5_,true,true,true);
                        this.updateState(STATE_DRAG);
                     }
                     else
                     {
                        this.isReplaceHero = false;
                        if(Boolean(hero) && Boolean(hero.htid >= 11001) && hero.htid <= 11006)
                        {
                           param2.sourceSp.dragOver();
                           param2.dragOver();
                           AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString("expeditionWorld.60"),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                           return;
                        }
                        _loc6_ = hero;
                        this.addItem(_loc5_,true,true,true);
                        this.updateState(STATE_DRAG);
                        AppFacade.instance.sendNotification(NoticeConst.SC_PERTNERORDEAL_FORMATION_REFRESHHERO,{
                           "hero":_loc5_,
                           "currHero":_loc6_
                        });
                     }
                  }
                  param2.sourceSp.dragOver();
                  param2.dragOver();
            }
         }
      }
      
      override public function dragOver() : void
      {
         super.dragOver();
         if(!this.isEnemy)
         {
            if(!this.isReplaceHero)
            {
               if(Boolean(hero) && Boolean(hero.htid >= 11001) && hero.htid <= 11006)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("expeditionWorld.60"),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
               this.clearInfo();
               AppFacade.instance.sendNotification(NoticeConst.SC_PERTNERORDEAL_FORMATION_REFRESHHERO,{"hero":hero});
            }
         }
      }
      
      public function addItem(param1:HeroDetailData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         this.clearInfo();
         addChildAt(_slotbg,1);
         if(this._isEnemy)
         {
            _itemSp.scaleX = -1;
            _itemSp.x = 50;
         }
         super.setItem(param1,param2,param3,true);
         this._isEnemy && this.setHeroTips();
      }
      
      override protected function rollHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this._isEnemy)
         {
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  this.parent.parent.parent && this.parent.parent.parent.addChild(this._heroTips);
                  _loc2_ = this.parent.parent.parent.globalToLocal(this.localToGlobal(new Point(this.width,0)));
                  this._heroTips.x = _loc2_.x;
                  this._heroTips.y = _loc2_.y;
                  this._heroTips.visible = true;
                  break;
               case MouseEvent.ROLL_OUT:
                  this._heroTips.parent && this._heroTips.parent.removeChild(this._heroTips);
                  this._heroTips.visible = false;
            }
         }
         else
         {
            super.rollHandler(param1);
         }
      }
      
      private function setHeroTips() : void
      {
         var _loc1_:int = int(hero.htid);
         var _loc2_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc2_.htid = _loc1_;
         _loc2_.killSkill.id = uint(HeroDataUtil.indexHeroKillSkillInfoADT(_loc1_).id);
         _loc2_.nomalSkill.id = uint(HeroDataUtil.indexHeroNormalSkillInfoADT(_loc1_).id);
         var _loc3_:PertnerOrdealGiftInfoADT = new PertnerOrdealGiftInfoADT();
         _loc3_.ini(_loc1_,HeroDataUtil.getHeroLevel(_loc1_),null,null,null,0,false);
         var _loc4_:Array = [];
         if(_loc2_.nomalSkill.id != 0)
         {
            _loc4_.push(_loc2_.nomalSkill);
         }
         if(_loc2_.killSkill.id != 0)
         {
            _loc4_.push(_loc2_.killSkill);
         }
         this._heroTips.setData(_loc1_,HeroDataUtil.indexHeroNameBytid(_loc1_),HeroDataUtil.indexHeroLevel(_loc1_),HeroDataUtil.indexHeroDesc(_loc1_),_loc4_,HeroDataUtil.indexHeroDevilApple(_loc1_),_loc3_);
      }
      
      private function getSkillTip(param1:SkillInfoADT) : UISprite
      {
         var _loc2_:UISprite = new UISprite();
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc2_.addChild(_loc3_);
         return _loc2_;
      }
      
      override public function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = _loc1_.addChild(new Bitmap(Bitmap(_itemSp.getChildAt(1)).bitmapData.clone())) as Bitmap;
         _loc1_.sourceSp = this;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         if(this._isEnemy)
         {
            _loc2_.x = _loc2_.width / 2;
            _loc2_.scaleX = -1;
         }
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
   }
}

