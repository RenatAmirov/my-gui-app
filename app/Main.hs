-- Main.hs

module Main (main) where

import Graphics.UI.Threepenny.Core
import qualified Graphics.UI.Threepenny as UI
import Control.Monad (void)

main :: IO ()
main = startGUI defaultConfig { jsPort = Just 8023 } setup

setup :: Window -> UI ()
setup window = void $ do
    -- Set the window title
    return window # set UI.title "Hello World App"

    -- Create a button element
    startButton <- UI.button # set UI.text "Start"

    -- Create a text label element (initially empty)
    outputLabel <- UI.p # set UI.text ""

    -- Define what happens when the button is clicked
    on UI.click startButton $ \_ -> do
        element outputLabel # set UI.text "Hello World!"

    -- Add the button and label to the window body
    getBody window #+ [element startButton, element outputLabel]
