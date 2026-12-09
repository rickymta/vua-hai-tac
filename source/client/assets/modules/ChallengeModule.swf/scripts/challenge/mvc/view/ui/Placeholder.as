package challenge.mvc.view.ui
{
   import challenge.mvc.view.utils.TextureName;
   import challenge.mvc.view.utils.ViewUtilities;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   
   public class Placeholder extends Sprite
   {
      
      private var _entryBTN:Sprite;
      
      private var _challengeBTN:Sprite;
      
      public function Placeholder()
      {
         super();
         this._entryBTN = addChild(ViewUtilities.getSpriteBTN()) as Sprite;
         this._entryBTN.addChild(UIManager.getUISkin(TextureName.BTN_ARENA_ENTRY));
         this._challengeBTN = addChild(ViewUtilities.getSpriteBTN()) as Sprite;
         this._challengeBTN.addChild(UIManager.getUISkin(TextureName.BTN_ARENA_CHALLENGE));
      }
      
      public function playTurnCard(param1:Number) : void
      {
         var turnCard:MovieClip = null;
         var _removeTC:Function = null;
         var frameRate:Number = param1;
         _removeTC = function():void
         {
            removeChild(turnCard);
         };
         turnCard = addChild(AssetManager.getMc(TextureName.MC_TURN_CARD)) as MovieClip;
         turnCard.x = this._entryBTN.width >> 1;
         turnCard.y = this._entryBTN.height >> 1;
         turnCard.gotoAndStop(1);
         TweenLite.to(turnCard,turnCard.totalFrames / frameRate,{
            "frame":turnCard.totalFrames,
            "onComplete":_removeTC
         });
      }
      
      public function get entryBTN() : Sprite
      {
         return this._entryBTN;
      }
      
      public function get challengeBTN() : Sprite
      {
         return this._challengeBTN;
      }
   }
}

