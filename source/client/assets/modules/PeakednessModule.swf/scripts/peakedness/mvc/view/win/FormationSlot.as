package peakedness.mvc.view.win
{
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import peakedness.mvc.event.DropEvent;
   import util.Globalization;
   
   public class FormationSlot extends PersonSlot
   {
      
      public static const STATE_UNUSE:int = 1;
      
      public static const STATE_DRAG:int = 2;
      
      private var _sortMC:UISkin;
      
      protected var bg:UISkin;
      
      private var isReplaceHero:Boolean;
      
      public function FormationSlot()
      {
         super();
         dragable = false;
         this.bg = addChild(UIManager.getUISkin("slot_unUse")) as UISkin;
         _itemSp.x = 13;
         _itemSp.y = 13;
         _slotbg.x = 13;
         _slotbg.y = 13;
         overbg.x = 13;
         overbg.y = 13;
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
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this._sortMC && this._sortMC.parent && removeChild(this._sortMC);
         this._sortMC = null;
         _slotbg.parent && removeChild(_slotbg);
      }
      
      public function updateState(param1:int) : void
      {
         removeChild(this.bg);
         this.bg.dispose();
         this.bg = null;
         switch(param1)
         {
            case STATE_UNUSE:
               this.bg = addChildAt(UIManager.getUISkin("slot_unUse"),0) as UISkin;
               dragable = false;
               break;
            case STATE_DRAG:
               this.bg = addChildAt(UIManager.getUISkin("slot_drag"),0) as UISkin;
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
         switch(param1)
         {
            case DragManager.DROP:
               if(_receiveDrag)
               {
                  _loc4_ = param2.sourceSp as PersonSlot;
                  _loc5_ = _loc4_.hero as HeroDetailData;
                  if(_loc4_ is FormationSlot)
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
                     AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_REFRESHHERO,{
                        "hero":_loc5_,
                        "currHero":_loc6_
                     });
                     AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_SAVE,{"isEnemy":-1});
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dragOver() : void
      {
         super.dragOver();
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
            AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_REFRESHHERO,{"hero":hero});
         }
         AppFacade.instance.sendNotification(NoticeConst.SC_PEAKEDNESS_FORMATION_SAVE,{"isEnemy":-1});
      }
      
      public function addItem(param1:HeroDetailData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         this.clearInfo();
         addChildAt(_slotbg,1);
         super.setItem(param1,param2,param3,param4);
      }
      
      override public function get width() : Number
      {
         return this.bg.width;
      }
      
      override public function get height() : Number
      {
         return this.bg.height;
      }
   }
}

